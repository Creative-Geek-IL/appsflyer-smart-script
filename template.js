const addConsentListener = require('addConsentListener');
const callInWindow = require('callInWindow');
const callLater = require('callLater');
const copyFromWindow = require('copyFromWindow');
const createQueue = require('createQueue');
const encodeUriComponent = require('encodeUriComponent');
const getQueryParameters = require('getQueryParameters');
const getTimestampMillis = require('getTimestampMillis');
const getType = require('getType');
const injectScript = require('injectScript');
const isConsentGranted = require('isConsentGranted');
const logToConsole = require('logToConsole');
const makeString = require('makeString');
const setInWindow = require('setInWindow');
const templateStorage = require('templateStorage');

const SCRIPT_BASE_URL = 'https://onelinksmartscript.appsflyer.com/onelink-smart-script-';
const SCRIPT_CACHE_TOKEN = 'appsflyerSmartScript';
const CONSENT_CALLBACKS_KEY = 'smart_script_consent_callbacks';
const JOBS_KEY = 'smart_script_jobs';
const IS_BUSY_KEY = 'smart_script_is_busy';
const IMPRESSION_TIMEOUT_MS = 3000;

// The script's names for the parameters it handles itself. All others are custom parameters.
const BUILT_IN_PARAMETERS = {
  pid: 'mediaSource',
  c: 'campaign',
  af_channel: 'channel',
  af_ad: 'ad',
  af_adset: 'adSet',
  deep_link_value: 'deepLinkValue',
  af_sub1: 'afSub1',
  af_sub2: 'afSub2',
  af_sub3: 'afSub3',
  af_sub4: 'afSub4',
  af_sub5: 'afSub5'
};

// Snapchat adds ScCid to its URLs, but the script only looks for sccid.
const CLICK_IDS = [
  { paramKey: 'gclid', keys: ['gclid'] },
  { paramKey: 'gbraid', keys: ['gbraid'] },
  { paramKey: 'wbraid', keys: ['wbraid'] },
  { paramKey: 'fbclid', keys: ['fbclid'] },
  { paramKey: 'ttclid', keys: ['ttclid'] },
  { paramKey: 'twclid', keys: ['twclid'] },
  { paramKey: 'sccid', keys: ['sccid', 'ScCid'] }
];

// Call-once methods. They share one flag, so only the first call of either one reaches GTM.
let isTagExecutionFinished = false;

const gtmOnSuccess = () => {
  if (isTagExecutionFinished) return;
  isTagExecutionFinished = true;
  data.gtmOnSuccess();
};

const gtmOnFailure = () => {
  if (isTagExecutionFinished) return;
  isTagExecutionFinished = true;
  data.gtmOnFailure();
};

/*==============================================================================
==============================================================================*/

const oneLinkUrl = getOneLinkUrl();
const mediaSourceDefault = toText(data.mediaSourceDefault);

if (!oneLinkUrl || !mediaSourceDefault) {
  log('No link generated: the OneLink URL or the default media source is empty.');
  return gtmOnFailure();
}

const isConsentPending = !runWhenConsentGranted(() => {
  loadScript(() => addJob(generateLink));
});

if (isConsentPending) {
  // The link is generated later, if consent is granted. Finish now to avoid 'Still running'.
  return gtmOnSuccess();
}

/*==============================================================================
  Vendor related functions
==============================================================================*/

function loadScript(onLoad) {
  // The script saves the URL parameters each time it loads, so it must load once per page.
  if (getType(copyFromWindow('AF_SMART_SCRIPT.generateOneLinkURL')) === 'function') {
    return onLoad();
  }

  const version =
    data.scriptVersion === 'pinned' && hasValue(data.scriptVersionNumber)
      ? 'v' + toText(data.scriptVersionNumber)
      : 'latest';
  injectScript(SCRIPT_BASE_URL + version + '.js', onLoad, gtmOnFailure, SCRIPT_CACHE_TOKEN);
}

function generateLink(onDone) {
  // Left over from an earlier link. The script replaces it shortly after it generates a new one.
  setInWindow('AF_SMART_SCRIPT.fireImpressionsLink', undefined, true);

  const result = callInWindow('AF_SMART_SCRIPT.generateOneLinkURL', getScriptArguments());
  const url = result && result.clickURL;
  setInWindow('AF_SMART_SCRIPT_RESULT', url ? { clickURL: url } : null, true);

  if (!url) {
    log('No link generated: this visit matches a skip list, or the settings are not valid.');
    gtmOnSuccess();
    return onDone();
  }

  sendDataLayerPush(url);

  // Separate, because the script throws an error if the element is not on the page. It must come
  // before the impression, as the next link starts after that and replaces the QR function.
  callLater(showQrCode);

  const shouldFireImpression = isTrue(data.fireImpression);
  waitForImpressionFunction((isReady) => {
    if (shouldFireImpression && isReady) callInWindow('AF_SMART_SCRIPT.fireImpressionsLink');
    onDone();
    if (shouldFireImpression && !isReady) {
      log('Impression not fired: the script did not prepare it in time.');
      return gtmOnFailure();
    }
    gtmOnSuccess();
  });
}

function getScriptArguments() {
  const scriptArguments = {
    oneLinkURL: oneLinkUrl,
    afParameters: getAfParameters(),
    referrerSkipList: toList(data.referrerSkipList),
    urlSkipList: toList(data.urlSkipList)
  };
  if (hasValue(data.webReferrerParameter)) {
    scriptArguments.webReferrer = toText(data.webReferrerParameter);
  }
  if (data.enableOrganicSearch) scriptArguments.SEO = true;
  return scriptArguments;
}

function getAfParameters() {
  const mapping = [
    { parameter: 'pid', keys: data.mediaSourceKeys, defaultValue: mediaSourceDefault },
    { parameter: 'c', keys: data.campaignKeys, defaultValue: data.campaignDefault }
  ]
    .concat(data.parameterMapping || [])
    .concat((data.customParameterMapping || []).filter(isAllowedCustomParameter));

  const afParameters = { afCustom: [] };
  const customNames = [];

  mapping.forEach((row) => {
    const name = toText(row.parameter);
    const config = { keys: toList(row.keys), defaultValue: encode(row.defaultValue) };
    if (!name || (!config.keys.length && !config.defaultValue)) return;

    const overrideValues = getOverrideValues(name);
    if (overrideValues) config.overrideValues = overrideValues;

    if (BUILT_IN_PARAMETERS[name]) {
      afParameters[BUILT_IN_PARAMETERS[name]] = config;
      return;
    }
    config.paramKey = name;
    customNames.push(name);
    afParameters.afCustom.push(config);
  });

  if (data.keepClickIds) {
    CLICK_IDS.forEach((clickId) => {
      if (customNames.indexOf(clickId.paramKey) !== -1) return;
      // The script adds click IDs from the current URL itself. Without a paramKey it adds nothing,
      // but still uses the keys to pick the right visit from the ones it saved.
      afParameters.afCustom.push(
        hasValue(getQueryParameters(clickId.paramKey)) ? { keys: clickId.keys } : clickId
      );
    });
  }

  if (isTrue(data.fireImpression) && data.enableCrossPlatform) {
    afParameters.afCustom.push({ paramKey: 'af_xplatform', keys: [], defaultValue: 'true' });
  }

  return afParameters;
}

// The field shows an error for these names too. This also covers names that come from a variable.
function isAllowedCustomParameter(row) {
  const name = toText(row.parameter);
  if (name !== 'pid' && name !== 'c') return true;
  log('Custom parameter "' + name + '" ignored: use the media source and campaign fields.');
  return false;
}

// The script compares and adds values as they appear in a URL, so both sides are encoded.
function getOverrideValues(parameter) {
  const rows = (data.valueOverrides || []).filter(
    (row) => toText(row.parameter) === parameter && toText(row.incomingValue)
  );
  if (!rows.length) return;

  const overrideValues = {};
  rows.forEach((row) => {
    overrideValues[encode(row.incomingValue)] = encode(row.newValue);
  });
  return overrideValues;
}

function sendDataLayerPush(url) {
  if (!data.enableDataLayerPush) return;

  const event = {
    event: toText(data.dataLayerEventName) || 'appsflyer_onelink_ready',
    appsflyer_onelink_url: url
  };
  if (hasValue(data.linkName)) event.appsflyer_onelink_name = toText(data.linkName);

  const dataLayerPush = createQueue('dataLayer');
  dataLayerPush(event);
}

function showQrCode() {
  if (!hasValue(data.qrElementId)) return;

  const options = {};
  if (hasValue(data.qrLogo)) options.logo = toText(data.qrLogo);
  // AppsFlyer's documentation calls this option colorCode, but the script reads codeColor.
  if (hasValue(data.qrColor)) options.codeColor = toText(data.qrColor);
  callInWindow('AF_SMART_SCRIPT.displayQrCode', toText(data.qrElementId), options);
}

function waitForImpressionFunction(callback) {
  const startTime = getTimestampMillis();
  const check = () => {
    if (getType(copyFromWindow('AF_SMART_SCRIPT.fireImpressionsLink')) === 'function') {
      return callback(true);
    }
    if (getTimestampMillis() - startTime > IMPRESSION_TIMEOUT_MS) return callback(false);
    callLater(check);
  };
  callLater(check);
}

// The script keeps one impression function for the whole page, so links are generated in turn.
function addJob(job) {
  const jobs = templateStorage.getItem(JOBS_KEY) || [];
  jobs.push(job);
  templateStorage.setItem(JOBS_KEY, jobs);
  if (!templateStorage.getItem(IS_BUSY_KEY)) runNextJob();
}

function runNextJob() {
  const jobs = templateStorage.getItem(JOBS_KEY) || [];
  const job = jobs[0];
  templateStorage.setItem(JOBS_KEY, jobs.slice(1));
  templateStorage.setItem(IS_BUSY_KEY, !!job);
  if (job) job(runNextJob);
}

function getOneLinkUrl() {
  let url = toText(data.oneLinkUrl);
  if (!url) return;
  if (url.indexOf('http://') === 0) url = url.slice(7);
  return url.indexOf('https://') === 0 ? url : 'https://' + url;
}

/*==============================================================================
  Consent
==============================================================================*/

// Returns true if the callback ran right away, false if it waits for consent.
function runWhenConsentGranted(callback) {
  const consentTypes = getRequiredConsentTypes();

  if (consentTypes.every((type) => isConsentGranted(type))) {
    callback();
    return true;
  }

  const callbacks = templateStorage.getItem(CONSENT_CALLBACKS_KEY) || [];
  callbacks.push({ consentTypes: consentTypes, run: callback });
  templateStorage.setItem(CONSENT_CALLBACKS_KEY, callbacks);
  consentTypes.forEach(listenToConsent);
  return false;
}

function getRequiredConsentTypes() {
  if (!data.enableConsentMode) return [];
  if (data.consentType === 'both') return ['ad_storage', 'analytics_storage'];
  return [data.consentType || 'ad_storage'];
}

function listenToConsent(consentType) {
  const listenerKey = 'smart_script_consent_listener_' + consentType;
  if (templateStorage.getItem(listenerKey)) return;
  templateStorage.setItem(listenerKey, true);

  addConsentListener(consentType, (changedType, granted) => {
    if (changedType !== consentType || !granted) return;

    const isReady = (item) =>
      item.consentTypes.every((type) => type === changedType || isConsentGranted(type));
    const callbacks = templateStorage.getItem(CONSENT_CALLBACKS_KEY) || [];
    templateStorage.setItem(
      CONSENT_CALLBACKS_KEY,
      callbacks.filter((item) => !isReady(item))
    );
    callbacks.filter(isReady).forEach((item) => item.run());
  });
}

/*==============================================================================
  Helpers
==============================================================================*/

function hasValue(value) {
  return value !== undefined && value !== null && value !== '';
}

function toText(value) {
  return hasValue(value) ? makeString(value).trim() : '';
}

function isTrue(value) {
  return value === true || value === 'true';
}

function encode(value) {
  return encodeUriComponent(toText(value));
}

// Accepts a comma-separated string or an array.
function toList(value) {
  if (!hasValue(value)) return [];
  const items = getType(value) === 'array' ? value : makeString(value).split(',');
  return items.map(toText).filter(hasValue);
}

function log(message) {
  logToConsole('[AppsFlyer Smart Script tag] ' + message);
}
