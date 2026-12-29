___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "AppsFlyer OneLink Smart Script by Creative Geek",
  "categories": [
    "ATTRIBUTION",
    "MARKETING",
    "ADVERTISING"
  ],
  "brand": {
    "id": "brand_dummy",
    "displayName": "Creative Geek",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAYAAADimHc4AAAEeElEQVR4nO2bQUgUURjHX10N6lIdMz0WaRBFXapDeCnSDnUJyi5eiqQOdkqzk4LkoSIoSMFLEdYxCdFLeZG0KG9pdjBUaAPZ1nR1+/4jE9u2u87M+958A/v9YOvNIt/h/3vvm/dm2C2moSlnFDFUgDAqQBgVIIwKEEYFCKMChFEBwqgAYVSAMCpAGBUgjAoQRgUIowKEUQHCqABhVIAwKkAYFSCMChBGBQijAoRRAcKoAGFUgDAqQBgVIEziBOzYVmXqaqrN7Pyi+Tq/QN/YcfzAPrZaLhAXcPboYXOCQqqv3Uv/76dvNrgz8Mx00CcMqOHXs60VFyICMMuvN542l0+dNNW7d9E3/xMmtEtUp+PiBZZacRO7AASPsCChHEFCazx2xNxraS4ZvE+QWlLEJgAhvbzd5rWJIJQLDfKe3rjqCQhCuVrSxCIAoY90dXrBBaVUaGFFglK1koBzAbgZIrAw4YNioSH0sCJBsVpJwamAqIGBwtBQY+JBj7cCwlJYK0k4E2ATGCgMbaS701tNUSislSScCUDbCXqTLEZ+aNg1tdMnKvm1koYTAZipmLE2+KFhBWElYUVFxa+VRJwIQPiQYIMfWt/Na95Bywa/VhJhF4DgIcAWhNb3ZsTM9D+iKztQq2IEcMxYgNB+ptN00r1CV3agVsUIyL0epH/tQWh4sIatrC2oVRECuNoP6Ho+aNrOn6ORPRUjwHa7mE8/9X+OVgYqRgBX/wdD4xOm4dBBGtlTMQJGu+96b6A4GP34yWtpHKiACKiACCRVQMNQnxnbmaGRPWszKfPr8TiNeFABIUm0gKTehDkFZN/PmcyLzzTigVVAUrehnAJWhqfN7+EvNOKBVQBaRhIPYpwCMk/GTXY6RSMeWAUAzkcReJ9QV1NtbGETsJw1S50jNOCDXQDXfQACuB7GcQng7v+AXQBXG4IArsfRXAK42w9gFwA4tqMQgMMTx4riEMC9/fRxIoBjFfgC8Epy8mGP2V5VRd9Gg0OAi9kPnAgAr9pvec/zo+ILALbbW1sB2alFkxmYpBE/zgTgJfokvUzfQzM4CvkCgE1bsxGQSy2b9P0xk8tk6YofZwIA3maNUiuK0j4KBUAoJNRF2JZGFkDbTvT9te9LdOEGpwJAVAmFAkDUWpEExBA+cC4ARAmumACAmzLuL2FWQmgBMYUPYhEAwgZXSgBAO+qlA1rQ7WkYAesUembgg1lPBft7W2IT4NPatPEDjc1WQzkBPnhU0dvSvOmNPpAAmvV4yLby9htdxEfsAgBmcGvjxk+USoUXRIAP6rQ2nSm5usoJwC5nlR4xrLybdbbTKYeIgHwwi/Gjuvqavf9sM8MI8MG9ppHOHjgI1tdW/11lhQJwqkWryU4tODlchUFcQDEQIH5Wio8tkPJj66qZW0uLh12MRAqoJFSAMCpAGBUgjAoQRgUIowKEUQHCqABhVIAwKkAYFSCMChBGBQijAoRRAcKoAGFUgDAqQBgVIIwKEEYFCKMChFEBwqgAYVSAMCpAGBUgzB+QVc8fFZ/xIQAAAABJRU5ErkJggg=="
  },
  "description": "Turns web visitors into app installs you can attribute. Creates an AppsFlyer OneLink from the page\u0027s URL parameters, for your buttons, a QR code or impressions. Documentation and support: https://github.com/Creative-Geek-IL/appsflyer-smart-script",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "oneLinkUrl",
    "displayName": "OneLink template URL",
    "simpleValueType": true,
    "help": "The template\u0027s domain and ID, for example \u003ci\u003ehttps://yourbrand.onelink.me/A1b2\u003c/i\u003e. Don\u0027t use a custom link URL, or add parameters.",
    "valueHint": "https://yourbrand.onelink.me/A1b2",
    "alwaysInSummary": true,
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      },
      {
        "type": "REGEX",
        "args": [
          "^(https?://)?[^/?#\\s]+/[^/?#\\s]+/?$"
        ],
        "errorMessage": "Enter a domain and template ID, such as https://yourbrand.onelink.me/A1b2"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "mediaSourceGroup",
    "displayName": "Media source and campaign",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "mediaSourceKeys",
        "displayName": "Media source: URL parameters",
        "simpleValueType": true,
        "help": "Separate several names with commas. The first one found in the URL is used. Names are case-sensitive. Leave empty to always use the default.",
        "defaultValue": "utm_source"
      },
      {
        "type": "TEXT",
        "name": "mediaSourceDefault",
        "displayName": "Media source: default value",
        "simpleValueType": true,
        "help": "Used if none of the parameters are in the URL. AppsFlyer requires it.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "valueHint": "website"
      },
      {
        "type": "TEXT",
        "name": "campaignKeys",
        "displayName": "Campaign: URL parameters",
        "simpleValueType": true,
        "help": "Separate several names with commas. The first one found in the URL is used. Names are case-sensitive.",
        "defaultValue": "utm_campaign"
      },
      {
        "type": "TEXT",
        "name": "campaignDefault",
        "displayName": "Campaign: default value (optional)",
        "simpleValueType": true
      },
      {
        "type": "CHECKBOX",
        "name": "enableOrganicSearch",
        "checkboxText": "Detect organic search and AI assistants",
        "simpleValueType": true,
        "help": "If there\u0027s no media source in the URL, uses the referrer to set one such as \u003ci\u003egoogle_organic_seo\u003c/i\u003e or \u003ci\u003echatgpt_organic_aeo\u003c/i\u003e, and sets the channel to \u003ci\u003eseo\u003c/i\u003e or \u003ci\u003eaeo\u003c/i\u003e. Needs script version 2.10.3 or later.",
        "defaultValue": false
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "parametersGroup",
    "displayName": "More parameters",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "LABEL",
        "name": "parametersLabel",
        "displayName": "Copy parameters from the page URL to the OneLink. Leave \u003cb\u003eURL parameters\u003c/b\u003e empty to always send the default, which can be a GTM variable.\u003cbr/\u003e\u003cbr/\u003e"
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "parameterMapping",
        "simpleTableColumns": [
          {
            "defaultValue": "af_channel",
            "displayName": "OneLink parameter",
            "name": "parameter",
            "type": "SELECT",
            "isUnique": true,
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "af_channel",
                "displayValue": "Channel (af_channel)"
              },
              {
                "value": "af_ad",
                "displayValue": "Ad (af_ad)"
              },
              {
                "value": "af_adset",
                "displayValue": "Ad set (af_adset)"
              },
              {
                "value": "deep_link_value",
                "displayValue": "Deep link value (deep_link_value)"
              },
              {
                "value": "af_sub1",
                "displayValue": "Sub parameter 1 (af_sub1)"
              },
              {
                "value": "af_sub2",
                "displayValue": "Sub parameter 2 (af_sub2)"
              },
              {
                "value": "af_sub3",
                "displayValue": "Sub parameter 3 (af_sub3)"
              },
              {
                "value": "af_sub4",
                "displayValue": "Sub parameter 4 (af_sub4)"
              },
              {
                "value": "af_sub5",
                "displayValue": "Sub parameter 5 (af_sub5)"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "URL parameters (comma-separated)",
            "name": "keys",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Default value",
            "name": "defaultValue",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add parameter",
        "displayName": "Standard parameters"
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "customParameterMapping",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "OneLink parameter",
            "name": "parameter",
            "type": "TEXT",
            "isUnique": true,
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              },
              {
                "type": "REGEX",
                "args": [
                  "^\\s*([^cp\\s].*|c[^\\s].*|p|p[^i].*|pi|pi[^d].*|pid[^\\s].*)$"
                ],
                "errorMessage": "Don\u0027t use pid or c here. Set them in the Media source and campaign section."
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "URL parameters (comma-separated)",
            "name": "keys",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Default value",
            "name": "defaultValue",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add custom parameter",
        "displayName": "Custom parameters",
        "help": "For any other parameter, such as \u003ci\u003edeep_link_sub1\u003c/i\u003e or \u003ci\u003eaf_dp\u003c/i\u003e. Set \u003ci\u003epid\u003c/i\u003e and \u003ci\u003ec\u003c/i\u003e in the \u003cb\u003eMedia source and campaign\u003c/b\u003e section."
      },
      {
        "type": "CHECKBOX",
        "name": "keepClickIds",
        "checkboxText": "Keep click IDs across pages",
        "simpleValueType": true,
        "help": "The script only adds click IDs, such as \u003ci\u003egclid\u003c/i\u003e and \u003ci\u003efbclid\u003c/i\u003e, that are in the current page\u0027s URL. This also adds those from an earlier page, for up to 2 hours.",
        "defaultValue": true
      },
      {
        "type": "TEXT",
        "name": "webReferrerParameter",
        "displayName": "Send the referrer in this parameter (optional)",
        "simpleValueType": true,
        "help": "Sends the URL that the visitor came from. Use \u003ci\u003eaf_channel\u003c/i\u003e to see it in dashboards, or \u003ci\u003eaf_sub1\u003c/i\u003e to \u003ci\u003eaf_sub5\u003c/i\u003e for raw data. Don\u0027t use a parameter that you already set above.",
        "valueHint": "af_sub5"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "overridesGroup",
    "displayName": "Value overrides",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "LABEL",
        "name": "overridesLabel",
        "displayName": "Replace specific incoming values. For the media source use \u003cb\u003epid\u003c/b\u003e, and for the campaign use \u003cb\u003ec\u003c/b\u003e.\u003cbr/\u003e\u003cbr/\u003e"
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "valueOverrides",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "OneLink parameter",
            "name": "parameter",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "valueHint": "pid"
          },
          {
            "defaultValue": "",
            "displayName": "Incoming value",
            "name": "incomingValue",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "New value",
            "name": "newValue",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          }
        ],
        "newRowButtonText": "Add override"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "skipGroup",
    "displayName": "Skip lists",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "referrerSkipList",
        "displayName": "Skip if the referrer contains",
        "simpleValueType": true,
        "help": "Separate several texts with commas. No link is generated for these visits. Useful for networks that already report their clicks, such as Meta and X.",
        "valueHint": "facebook,twitter"
      },
      {
        "type": "TEXT",
        "name": "urlSkipList",
        "displayName": "Skip if the page URL contains",
        "simpleValueType": true,
        "help": "Separate several texts with commas. For example, \u003ci\u003eaf_r\u003c/i\u003e skips visits that came through an AppsFlyer link.",
        "valueHint": "af_r"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "outputGroup",
    "displayName": "Use the link",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "LABEL",
        "name": "outputLabel",
        "displayName": "The link is always available in \u003cb\u003eAF_SMART_SCRIPT_RESULT.clickURL\u003c/b\u003e. GTM templates can\u0027t change page elements, so your site or a Custom HTML tag must add it to your buttons. The README has an example.\u003cbr/\u003e\u003cbr/\u003e"
      },
      {
        "type": "CHECKBOX",
        "name": "enableDataLayerPush",
        "checkboxText": "Push an event to the Data Layer when the link is ready",
        "simpleValueType": true,
        "help": "Adds \u003ci\u003eappsflyer_onelink_url\u003c/i\u003e to the event. You can use it to trigger the tag that updates your buttons. Your Data Layer must have the default name, \u003ci\u003edataLayer\u003c/i\u003e.",
        "defaultValue": false,
        "subParams": [
          {
            "type": "TEXT",
            "name": "dataLayerEventName",
            "displayName": "Event name",
            "simpleValueType": true,
            "defaultValue": "appsflyer_onelink_ready",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "enablingConditions": [
              {
                "paramName": "enableDataLayerPush",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "linkName",
            "displayName": "Link name (optional)",
            "simpleValueType": true,
            "help": "Sent as \u003ci\u003eappsflyer_onelink_name\u003c/i\u003e. Use it to tell links apart if several of these tags fire on a page.",
            "enablingConditions": [
              {
                "paramName": "enableDataLayerPush",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "qrElementId",
        "displayName": "QR code: element ID (optional)",
        "simpleValueType": true,
        "help": "Shows a QR code of the link inside this element, which must be on the page when the tag fires.\u003cbr/\u003e\u003cbr/\u003eIf only some pages have it, use a variable that returns undefined on the others.",
        "valueHint": "my_qr_code_div_id"
      },
      {
        "type": "TEXT",
        "name": "qrLogo",
        "displayName": "QR code: logo URL (optional)",
        "simpleValueType": true,
        "help": "An image URL or data URI."
      },
      {
        "type": "TEXT",
        "name": "qrColor",
        "displayName": "QR code: color (optional)",
        "simpleValueType": true,
        "help": "A hex color. Black is used if it\u0027s empty.",
        "valueHint": "#000000",
        "valueValidators": [
          {
            "type": "REGEX",
            "args": [
              "^(#([A-Fa-f0-9]{3}|[A-Fa-f0-9]{6}))?$"
            ],
            "errorMessage": "Enter a hex color, such as #004751"
          }
        ]
      },
      {
        "type": "SELECT",
        "name": "fireImpression",
        "displayName": "Fire an impression",
        "macrosInSelect": true,
        "selectItems": [
          {
            "value": true,
            "displayValue": "True"
          },
          {
            "value": false,
            "displayValue": "False"
          }
        ],
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Reports to AppsFlyer that the visitor saw the link.\u003cbr/\u003e\u003cbr/\u003eThis counts one impression each time the tag fires. To count only some pages, use a variable that returns true on those pages."
      },
      {
        "type": "CHECKBOX",
        "name": "enableCrossPlatform",
        "checkboxText": "Allow impressions from desktop and consoles",
        "simpleValueType": true,
        "help": "Adds \u003ci\u003eaf_xplatform=true\u003c/i\u003e to the link when an impression is fired. Your OneLink template must support cross-platform attribution.",
        "defaultValue": false
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "consentGroup",
    "displayName": "Consent settings",
    "groupStyle": "ZIPPY_OPEN_ON_PARAM",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "enableConsentMode",
        "checkboxText": "Wait for Consent Mode",
        "simpleValueType": true,
        "help": "Smart Script saves URL parameters and the referrer in the browser\u0027s localStorage as soon as it loads. With this on, it doesn\u0027t load until consent is granted. If that happens on a later page, the landing page\u0027s parameters are lost.",
        "defaultValue": false,
        "subParams": [
          {
            "type": "SELECT",
            "name": "consentType",
            "displayName": "Required consent",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "ad_storage",
                "displayValue": "ad_storage"
              },
              {
                "value": "analytics_storage",
                "displayValue": "analytics_storage"
              },
              {
                "value": "both",
                "displayValue": "Both"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "ad_storage",
            "enablingConditions": [
              {
                "paramName": "enableConsentMode",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "scriptGroup",
    "displayName": "Script version",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "RADIO",
        "name": "scriptVersion",
        "displayName": "Smart Script version",
        "radioItems": [
          {
            "value": "latest",
            "displayValue": "Latest"
          },
          {
            "value": "pinned",
            "displayValue": "Specific version"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "latest",
        "help": "The script is loaded from AppsFlyer. The latest version gets AppsFlyer\u0027s fixes automatically. If several of these tags fire on a page, the first one decides the version."
      },
      {
        "type": "TEXT",
        "name": "scriptVersionNumber",
        "displayName": "Version number",
        "simpleValueType": true,
        "defaultValue": "2.10.6",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          },
          {
            "type": "REGEX",
            "args": [
              "^[0-9]+\\.[0-9]+\\.[0-9]+$"
            ],
            "errorMessage": "Enter a version such as 2.10.6"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "scriptVersion",
            "paramValue": "pinned",
            "type": "EQUALS"
          }
        ]
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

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


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "AF_SMART_SCRIPT.generateOneLinkURL"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "AF_SMART_SCRIPT.displayQrCode"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "AF_SMART_SCRIPT.fireImpressionsLink"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "AF_SMART_SCRIPT_RESULT"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "dataLayer"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://onelinksmartscript.appsflyer.com/*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "get_url",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urlParts",
          "value": {
            "type": 1,
            "string": "any"
          }
        },
        {
          "key": "queriesAllowed",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "analytics_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_template_storage",
        "versionId": "1"
      },
      "param": []
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: '[Link] Loads the latest script and generates a link'
  code: |-
    runCode(mockData);
    runLater();

    assertThat(injectedUrls).isEqualTo(['https://onelinksmartscript.appsflyer.com/onelink-smart-script-latest.js']);
    assertThat(scriptCalls).isEqualTo([
      {
        oneLinkURL: 'https://brand.onelink.me/A1b2',
        afParameters: {
          afCustom: [],
          mediaSource: { keys: ['utm_source'], defaultValue: 'website' },
          campaign: { keys: ['utm_campaign'], defaultValue: '' }
        },
        referrerSkipList: [],
        urlSkipList: []
      }
    ]);
    assertThat(win.AF_SMART_SCRIPT_RESULT).isEqualTo({ clickURL: clickUrl });
    assertThat(dataLayerPushes.length).isEqualTo(0);
    assertThat(qrCalls.length).isEqualTo(0);
    assertThat(impressions.length).isEqualTo(0);
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();
- name: '[Script] Loads a pinned version'
  code: |-
    mockData.scriptVersion = 'pinned';
    mockData.scriptVersionNumber = '2.10.6';

    runCode(mockData);

    assertThat(injectedUrls).isEqualTo(['https://onelinksmartscript.appsflyer.com/onelink-smart-script-v2.10.6.js']);
- name: '[Script] Is not loaded again when it is already on the page'
  code: |-
    loadFakeScript();

    runCode(mockData);
    runLater();

    assertThat(injectedUrls.length).isEqualTo(0);
    assertThat(scriptCalls.length).isEqualTo(1);
    assertApi('gtmOnSuccess').wasCalled();
- name: '[Script] A failed load calls gtmOnFailure'
  code: |-
    scriptLoads = false;

    runCode(mockData);

    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: '[Link] Adds https to the OneLink URL'
  code: |-
    mockData.oneLinkUrl = ' brand.onelink.me/A1b2 ';

    runCode(mockData);

    assertThat(scriptCalls[0].oneLinkURL).isEqualTo('https://brand.onelink.me/A1b2');
- name: '[Link] An empty OneLink URL or default media source fails the tag'
  code: |-
    mockData.mediaSourceDefault = undefined;
    runCode(mockData);

    mockData.mediaSourceDefault = 'website';
    mockData.oneLinkUrl = undefined;
    runCode(mockData);

    assertThat(injectedUrls.length).isEqualTo(0);
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: '[Link] A skipped visit pushes nothing and clears the result'
  code: |-
    clickUrl = null;
    mockData.enableDataLayerPush = true;
    mockData.qrElementId = 'qr';
    mockData.fireImpression = true;

    runCode(mockData);
    runLater();

    assertThat(win.AF_SMART_SCRIPT_RESULT).isEqualTo(null);
    assertThat(dataLayerPushes.length).isEqualTo(0);
    assertThat(qrCalls.length).isEqualTo(0);
    assertThat(impressions.length).isEqualTo(0);
    assertApi('gtmOnSuccess').wasCalled();
- name: '[Parameters] Maps standard and custom parameters and skips empty rows'
  code: |-
    mockData.parameterMapping = [
      { parameter: 'af_channel', keys: 'utm_medium, channel', defaultValue: 'web' },
      { parameter: 'deep_link_value', keys: '', defaultValue: 'shoes & bags' },
      { parameter: 'af_ad', keys: '', defaultValue: undefined }
    ];
    mockData.customParameterMapping = [
      { parameter: 'deep_link_sub1', keys: 'page_id', defaultValue: '' },
      { parameter: 'af_sub1', keys: 'ref', defaultValue: '' }
    ];

    runCode(mockData);

    const afParameters = scriptCalls[0].afParameters;
    assertThat(afParameters.channel).isEqualTo({ keys: ['utm_medium', 'channel'], defaultValue: 'web' });
    assertThat(afParameters.deepLinkValue).isEqualTo({ keys: [], defaultValue: 'shoes%20%26%20bags' });
    assertThat(afParameters.ad).isUndefined();
    assertThat(afParameters.afSub1).isEqualTo({ keys: ['ref'], defaultValue: '' });
    assertThat(afParameters.afCustom).isEqualTo([
      { keys: ['page_id'], defaultValue: '', paramKey: 'deep_link_sub1' }
    ]);
- name: '[Parameters] Custom pid and c never replace the media source and campaign'
  code: |-
    mockData.customParameterMapping = [
      { parameter: 'pid', keys: 'x', defaultValue: 'wrong' },
      { parameter: ' c ', keys: 'y', defaultValue: 'wrong' },
      { parameter: 'cid', keys: 'z', defaultValue: '' }
    ];

    runCode(mockData);

    const afParameters = scriptCalls[0].afParameters;
    assertThat(afParameters.mediaSource).isEqualTo({ keys: ['utm_source'], defaultValue: 'website' });
    assertThat(afParameters.campaign).isEqualTo({ keys: ['utm_campaign'], defaultValue: '' });
    assertThat(afParameters.afCustom).isEqualTo([{ keys: ['z'], defaultValue: '', paramKey: 'cid' }]);
- name: '[Parameters] Encodes both sides of a value override'
  code: |-
    mockData.valueOverrides = [
      { parameter: 'c', incomingValue: 'summer sale', newValue: 'summer 27' },
      { parameter: 'pid', incomingValue: 'fb', newValue: 'facebook_web' }
    ];

    runCode(mockData);

    const afParameters = scriptCalls[0].afParameters;
    assertThat(afParameters.campaign.overrideValues).isEqualTo({ 'summer%20sale': 'summer%2027' });
    assertThat(afParameters.mediaSource.overrideValues).isEqualTo({ fb: 'facebook_web' });
- name: '[Click IDs] Adds only the click IDs that are not in the current URL'
  code: |-
    mockData.keepClickIds = true;
    mockData.customParameterMapping = [{ parameter: 'ttclid', keys: 'my_ttclid', defaultValue: '' }];
    query = { gclid: 'G1' };

    runCode(mockData);

    const custom = scriptCalls[0].afParameters.afCustom;
    assertThat(custom[0].paramKey).isEqualTo('ttclid');
    assertThat(custom[1]).isEqualTo({ keys: ['gclid'] });
    assertThat(custom.map((item) => item.paramKey)).isEqualTo(
      ['ttclid', undefined, 'gbraid', 'wbraid', 'fbclid', 'twclid', 'sccid']
    );
    assertThat(custom[6].keys).isEqualTo(['sccid', 'ScCid']);
- name: '[Options] Passes the referrer, organic search and skip lists'
  code: |-
    mockData.webReferrerParameter = 'af_sub5';
    mockData.enableOrganicSearch = true;
    mockData.referrerSkipList = 'twitter, facebook,,';
    mockData.urlSkipList = ['af_r'];

    runCode(mockData);

    assertThat(scriptCalls[0].webReferrer).isEqualTo('af_sub5');
    assertThat(scriptCalls[0].SEO).isEqualTo(true);
    assertThat(scriptCalls[0].referrerSkipList).isEqualTo(['twitter', 'facebook']);
    assertThat(scriptCalls[0].urlSkipList).isEqualTo(['af_r']);
- name: '[Data Layer] Pushes the default event'
  code: |-
    mockData.enableDataLayerPush = true;

    runCode(mockData);

    assertThat(dataLayerPushes).isEqualTo([
      { event: 'appsflyer_onelink_ready', appsflyer_onelink_url: clickUrl }
    ]);
- name: '[Data Layer] Pushes a custom event with the link name'
  code: |-
    mockData.enableDataLayerPush = true;
    mockData.dataLayerEventName = 'my_event';
    mockData.linkName = 'footer';

    runCode(mockData);

    assertThat(dataLayerPushes).isEqualTo([
      { event: 'my_event', appsflyer_onelink_url: clickUrl, appsflyer_onelink_name: 'footer' }
    ]);
- name: '[QR Code] Is shown with a logo and color'
  code: |-
    mockData.qrElementId = 'qr';
    mockData.qrLogo = 'https://example.com/logo.png';
    mockData.qrColor = '#004751';

    runCode(mockData);
    runLater();

    assertThat(qrCalls).isEqualTo([['qr', { logo: 'https://example.com/logo.png', codeColor: '#004751' }]]);
- name: '[Impression] Fires once the script is ready'
  code: |-
    mockData.fireImpression = 'true';
    mockData.enableCrossPlatform = true;

    runCode(mockData);
    assertThat(impressions.length).isEqualTo(0);
    assertApi('gtmOnSuccess').wasNotCalled();

    runLater();
    assertThat(impressions).isEqualTo([clickUrl]);
    assertThat(scriptCalls[0].afParameters.afCustom).isEqualTo([
      { paramKey: 'af_xplatform', keys: [], defaultValue: 'true' }
    ]);
    assertApi('gtmOnSuccess').wasCalled();
- name: '[Impression] Is not fired for false or undefined'
  code: |-
    [false, 'false', undefined].forEach((value) => {
      mockData.fireImpression = value;
      mockData.enableCrossPlatform = true;
      runCode(mockData);
      runLater();
    });

    assertThat(impressions.length).isEqualTo(0);
    assertThat(scriptCalls.length).isEqualTo(3);
    assertThat(scriptCalls[0].afParameters.afCustom.length).isEqualTo(0);
- name: '[Impression] A timeout fails the tag but keeps the link'
  code: |-
    mockData.fireImpression = true;
    impressionIsPrepared = false;

    runCode(mockData);
    runLater();

    assertThat(impressions.length).isEqualTo(0);
    assertThat(win.AF_SMART_SCRIPT_RESULT).isEqualTo({ clickURL: clickUrl });
    assertApi('gtmOnFailure').wasCalled();
- name: '[Impression] Several tags on a page each fire their own link'
  code: |-
    mockData.fireImpression = true;
    clickUrl = 'https://brand.onelink.me/first';
    runCode(mockData);

    clickUrl = 'https://brand.onelink.me/second';
    mockData.fireImpression = false;
    runCode(mockData);
    assertThat(scriptCalls.length).isEqualTo(1);

    runLater();
    assertThat(scriptCalls.length).isEqualTo(2);
    assertThat(impressions).isEqualTo(['https://brand.onelink.me/first']);
    assertThat(injectedUrls.length).isEqualTo(1);
- name: '[Consent] Nothing loads until consent is granted'
  code: |-
    mockData.enableConsentMode = true;
    mockData.consentType = 'both';
    consentState = { ad_storage: false, analytics_storage: false };

    runCode(mockData);
    changeConsent('ad_storage', true);
    assertThat(injectedUrls.length).isEqualTo(0);
    assertApi('gtmOnSuccess').wasCalled();

    changeConsent('analytics_storage', true);
    runLater();
    assertThat(injectedUrls.length).isEqualTo(1);
    assertThat(scriptCalls.length).isEqualTo(1);
- name: '[Consent] Runs right away when consent is already granted'
  code: |-
    mockData.enableConsentMode = true;
    consentState = { ad_storage: true };

    runCode(mockData);

    assertThat(injectedUrls.length).isEqualTo(1);
    assertApi('addConsentListener').wasNotCalled();
setup: |-
  // A small fake window. Nested keys such as 'AF_SMART_SCRIPT.displayQrCode' are full paths.
  const win = {};
  let scriptCalls = [];
  let qrCalls = [];
  let impressions = [];
  let clickUrl = 'https://brand.onelink.me/A1b2?pid=google';

  const loadFakeScript = () => {
    win['AF_SMART_SCRIPT.generateOneLinkURL'] = (options) => {
      scriptCalls.push(options);
      if (!clickUrl) return null;
      const url = clickUrl;
      if (impressionIsPrepared) {
        later.push(() => {
          win['AF_SMART_SCRIPT.fireImpressionsLink'] = () => impressions.push(url);
        });
      }
      return { clickURL: url };
    };
    win['AF_SMART_SCRIPT.displayQrCode'] = (id, options) => qrCalls.push([id, options]);
  };

  let later = [];
  let impressionIsPrepared = true;
  let now = 1000;
  mock('callLater', (callback) => {
    later.push(callback);
  });
  mock('getTimestampMillis', () => now);
  // Runs everything that waits for callLater. Each round takes 100 ms.
  const runLater = () => {
    for (let i = 0; i < 100 && later.length; i++) {
      const callbacks = later;
      later = [];
      now += 100;
      callbacks.forEach((callback) => callback());
    }
  };

  mock('copyFromWindow', (key) => win[key]);
  mock('setInWindow', (key, value, overrideExisting) => {
    if (win[key] !== undefined && !overrideExisting) return false;
    win[key] = value;
    return true;
  });
  mock('callInWindow', (key, first, second) => win[key](first, second));

  let dataLayerPushes = [];
  mock('createQueue', (name) => (item) => {
    if (name === 'dataLayer') dataLayerPushes.push(item);
  });

  let scriptLoads = true;
  let injectedUrls = [];
  mock('injectScript', (url, onSuccess, onFailure) => {
    injectedUrls.push(url);
    if (!scriptLoads) return onFailure();
    loadFakeScript();
    onSuccess();
  });

  let query = {};
  mock('getQueryParameters', (key) => query[key]);

  let consentState = {};
  let consentListeners = [];
  mock('isConsentGranted', (type) => !!consentState[type]);
  mock('addConsentListener', (type, listener) => {
    consentListeners.push({ type: type, listener: listener });
  });
  const changeConsent = (type, granted) => {
    consentState[type] = granted;
    consentListeners.forEach((item) => {
      if (item.type === type) item.listener(type, granted);
    });
  };

  const storage = {};
  mockObject('templateStorage', {
    getItem: (key) => storage[key],
    setItem: (key, value) => {
      storage[key] = value;
    }
  });

  const mockData = {
    oneLinkUrl: 'https://brand.onelink.me/A1b2',
    mediaSourceKeys: 'utm_source',
    mediaSourceDefault: 'website',
    campaignKeys: 'utm_campaign',
    scriptVersion: 'latest',
    keepClickIds: false,
    fireImpression: false,
    enableDataLayerPush: false,
    enableConsentMode: false
  };


___NOTES___

2026-12-29 - Change Notes:
  - First version.
