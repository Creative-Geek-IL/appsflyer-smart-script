# AppsFlyer OneLink Smart Script tag for Google Tag Manager (web)

Loads [AppsFlyer OneLink Smart Script V2](https://dev.appsflyer.com/hc/docs/dl_smart_script_v2) and turns the page's URL parameters into a OneLink that you can use for buttons, a QR code or impressions. This is not an official AppsFlyer template.

It covers mobile OneLinks. PC, console, CTV and Steam links (`generateDirectClickURL`) are not supported.

## Install

1. In your web container, open **Templates** > **Tag Templates** > **New**.
2. In the menu (three dots), select **Import** and choose `template.tpl`.
3. Save, then create a tag from the template.
4. Fire it on a **DOM Ready** trigger, on all pages.

Use all pages even if only some have a button. The script saves the URL parameters, so a visitor who lands on one page and clicks a button on another still gets the right link. DOM Ready makes sure that your buttons and QR element exist.

Remove any old Smart Script Custom HTML tag first.

## Set up the link

| Section | What it does |
| --- | --- |
| **OneLink template URL** | The template's domain and ID, such as `https://yourbrand.onelink.me/A1b2` |
| **Media source and campaign** | Which URL parameters to read, and the default if they're missing |
| **More parameters** | Other OneLink parameters. A default value can be a GTM variable, such as a product ID for `deep_link_value` |
| **Value overrides** | Replaces specific incoming values, such as `fb` with `facebook_web` |
| **Skip lists** | Visits that shouldn't get a link |

In **Custom parameters**, `pid` and `c` are not allowed, because they have their own fields under **Media source and campaign**.

Enter values as plain text. The tag encodes them for the URL.

If several tags use this template on one page, the script loads once and the links are generated in turn.

## Add the link to your buttons

GTM templates can't change page elements, so this step needs your site's code or a Custom HTML tag.

1. In the template tag, turn on **Push an event to the Data Layer when the link is ready**.
2. Create a **Custom Event** trigger named `appsflyer_onelink_ready`. If only some pages have the buttons, limit the trigger to those pages.
3. Create a **Custom HTML** tag with that trigger and this code, based on [AppsFlyer's example](https://dev.appsflyer.com/hc/docs/dl_smart_script_v2#use-google-tag-manager). Replace the IDs with those of your buttons:

```html
<script>
  var result_url = AF_SMART_SCRIPT_RESULT.clickURL;
  if (result_url) {
    document.getElementById('andrd_link').setAttribute('href', result_url);
    document.getElementById('ios_link').setAttribute('href', result_url);
  }
</script>
```

Leave out the QR code and impression parts of AppsFlyer's example, because the template does both.

The event contains:

| Key | Value |
| --- | --- |
| `event` | `appsflyer_onelink_ready`, or the name you set |
| `appsflyer_onelink_url` | The link |
| `appsflyer_onelink_name` | The **Link name**, if you set one |

If a page has several links, use `appsflyer_onelink_url` through a Data Layer Variable instead of `AF_SMART_SCRIPT_RESULT`, which only holds the last one.

No event is pushed for skipped visits, and `AF_SMART_SCRIPT_RESULT` is `null`. The buttons keep their original links.

## QR code

Enter the ID of an element on the page. Set the size in CSS, for example `#my_qr_code_div_id canvas { width: 200px; height: 200px; }`.

Each time the tag fires, it adds another QR code to the element, so fire it once per page view.

## Impressions

Every firing counts as an impression. To count only the pages where the link is visible, use a variable that returns `true` on those pages.

## Click IDs

The script adds `gclid`, `gbraid`, `wbraid`, `fbclid`, `ttclid`, `twclid` and `sccid` only if they are in the current page's URL. **Keep click IDs across pages** also adds the ones from an earlier page, for up to 2 hours. It also reads Snapchat's `ScCid` spelling, which the script doesn't recognize, and sends it as `sccid`.

## Consent

Smart Script saves the URL parameters and the referrer in `localStorage` as soon as it loads. With **Wait for Consent Mode** on, it doesn't load until `ad_storage`, `analytics_storage` or both are granted. If that happens on a later page, the landing page's parameters are lost.

## Content Security Policy

| Directive | Hosts |
| --- | --- |
| `script-src` | `https://onelinksmartscript.appsflyer.com` |
| `img-src` | `https://impressions.onelink.me` (impressions), and the host of your QR logo |

## License

Apache 2.0
