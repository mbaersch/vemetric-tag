# Vemetric (unofficial) – GTM Tag Template

An **unofficial** Google Tag Manager tag template for [Vemetric](https://vemetric.com/) web and product
analytics. It replaces Custom HTML snippets:

- **Initialization** – loads Vemetric with optional consent check and tracking options
- **Actions** – identify / update / reset user, pageviews and custom events with user data via the
  [Vemetric JavaScript SDK](https://vemetric.com/docs/sdks/javascript)

Companion for server-side GTM: [Vemetric (unofficial) – Server-side](https://github.com/mbaersch/vemetric-tag-server).
Tracks events with visitor IP address and user agent, identifies and updates users from the server, also
without any browser tracking.

This template is not affiliated with or supported by Vemetric.

[![Template Status](https://img.shields.io/badge/Community%20Template%20Gallery%20Status-published-green)](https://tagmanager.google.com/gallery/#/owners/mbaersch/templates/vemetric-tag) ![Repo Size](https://img.shields.io/github/repo-size/mbaersch/vemetric-tag) ![License](https://img.shields.io/github/license/mbaersch/vemetric-tag)

## Setup

1. Import `template.tpl` in GTM under *Templates → Tag Templates → New → ⋮ → Import*.
2. Create an **init tag**: check *Initialize Vemetric*, enter project token (`data-token` of your snippet)
   and fire it on *Initialization – All Pages*. Remove any Custom HTML tag that loads Vemetric.
3. Create **action tags** as needed, e.g. identify after login or events on conversions.

Init and actions can be combined in one tag. Firing an init tag again is safe: Vemetric is loaded only once
per page.

## How loading works

The official snippet passes options as `data-*` attributes of the script tag, which sandboxed templates
cannot set. Without these attributes `main.js` reads its options from `window.vmtrcOptions`:

1. The template sets `window.vmtrcOptions = {token, ...}` and injects `https://cdn.vemetric.com/main.js`.
2. `main.js` initializes Vemetric with these options (automatic pageview included) and provides
   `window.vmtrc(method, ...args)`.
3. The template calls all methods via `window.vmtrc`.

Actions that fire while the script is loading are buffered by the template and run after Vemetric has
initialized.

## Initialization

| Field | Vemetric option |
|---|---|
| Project token | `token` |
| Track pageviews | `trackPageViews` – initial pageview and history changes in single page apps (default on) |
| Track outbound links | `trackOutboundLinks` (default on) |
| Track clicks on data-vmtrc elements | `trackDataAttributes` – event name from `data-vmtrc`, event data from `data-vmtrc-*` attributes (default on) |
| Allow cookies | `allowCookies` – value such as a variable: `true`, `1`, `"true"`, `"granted"` or `"yes"` allow cookies. Empty (default): no cookies, users are only recognized within a session |
| Masked paths | `maskPaths` – matching paths are replaced by the pattern, `*` matches one path segment, e.g. `/users/*` |
| API host | `host` – own proxy as URL or as path on same domain (e.g. `/vmtrc`); default `https://hub.vemetric.com` |
| Script URL | default `https://cdn.vemetric.com/main.js` – see below |
| Track on localhost | `allowLocalhost` – for tests on a local server |

### Other script URL

Vemetric's cloud loads `main.js` from `cdn.vemetric.com`. If you serve the script from another URL (e.g. via
your own proxy), enter it in *Script URL* and add it to permission *Injects scripts* of the template
(*Templates → Vemetric (unofficial) → Permissions*). Otherwise GTM blocks the script.

### Consent

Vemetric has no consent API. The template therefore loads Vemetric **only with consent**:

| Consent check | Behavior |
|---|---|
| None | Vemetric is loaded. Use triggers or GTM's built-in consent checks to control the tag. |
| Google Consent Mode | Reads selected consent type (default `analytics_storage`). If consent is granted later on same page, a consent listener loads Vemetric. |
| Manual | A value such as a variable: `true`, `1`, `"true"`, `"granted"` or `"yes"` count as granted. Fire the tag again after a consent decision to apply it. |

If consent is revoked:

- **while Vemetric is loading**: the template removes the token from `window.vmtrcOptions`, so Vemetric does
  not initialize at all (it logs *Please provide your Public Token* to the console). Buffered actions are
  dropped.
- **after Vemetric has loaded**: actions of this template are dropped. Vemetric has no stop method, so its
  automatic tracking (pageviews in single page apps, outbound links, `data-vmtrc` clicks) stays active until
  the next page load. If this is not acceptable, turn off automatic tracking and use actions instead.

If consent is granted again on the same page, actions run again; if Vemetric was not initialized because of
a revoke while loading, the template initializes it now.

### Cookieless and hybrid tracking

Without cookies, Vemetric stores its IDs in sessionStorage only. For hybrid tracking, load Vemetric without
consent check (or with a consent type of your choice) and fill *Allow cookies* with a variable that holds the
cookie consent. The value is read once when Vemetric loads: if cookie consent is granted later on the same
page, cookies are used from the next page load on. An identify action can allow cookies for its own call
(see below).

## Actions

Actions run in this order, independent of their order in the tag:

| # | Action | Vemetric API |
|---|---|---|
| 1 | User: identify | `identify({identifier, displayName, avatarUrl, data: {set, setOnce, unset}, allowCookies})` |
| 1 | User: update user data | `updateUser({displayName, avatarUrl, set, setOnce, unset})` |
| 1 | User: reset (logout) | `resetUser()` |
| 2 | Track pageview | `trackPageView()` – repeated calls for the same URL are ignored |
| 3 | Track event | `trackEvent(name, {eventData, userData: {set, setOnce, unset}, beacon})` |

- Values from variables keep their type. *Unset* takes a comma separated list of keys.
- *Allow cookies for identified user* sets `allowCookies` for this identify call only, even if cookies are not
  allowed in initialization. Like in initialization, it accepts a variable (`true`, `1`, `"true"`, `"granted"`
  or `"yes"`).
- `identify` completes asynchronously: events of the same tag are sent before the user is assigned, and
  `updateUser` calls during an identify are skipped by Vemetric. Use an identify tag before tags that rely on
  it. Avoid names or email addresses as identifier.
- *Send as beacon* uses `navigator.sendBeacon`, for events right before leaving a page.

While Vemetric is loading, actions are buffered and run after initialization, so actions in the init tag
itself or in tags firing shortly after it need no tag sequencing. Actions without consent or before the init
tag has fired are dropped, not replayed after a later consent: if an action tag can fire before the init tag,
use tag sequencing (init tag as setup tag). If Vemetric was loaded in another way (e.g. the official
snippet), the template calls `window.vmtrc` directly; consent handling then does not apply.

## Debugging

All steps are written to the browser console in GTM preview mode, prefixed with `[Vemetric tag]`. Invalid
input (e.g. identify without identifier) makes the tag report *Failed* in Tag Assistant.

Vemetric ignores all requests on `localhost` (unless *Track on localhost* is set), on `file:` URLs and in
automated browsers (`navigator.webdriver`).

## Permissions

| Permission | Scope |
|---|---|
| Injects scripts | `https://cdn.vemetric.com/main.js` |
| Accesses global variables | `vmtrcOptions` (read/write), `vmtrc` (read/execute) |
| Accesses consent state | read only, standard consent types |
| Accesses template storage | loading and consent state, buffered actions per page |
| Logs to console | debug mode only |

## Development

The tests in the `___TESTS___` section of `template.tpl` run in the GTM template editor (*Tests → Run
tests*). For quick local checks of the template logic there is a Node runner with a minimal emulation of
the sandbox APIs:

```bash
node res/run-tests.js            # VERBOSE=1 also prints the logToConsole output
```

It does not replace the test run in GTM: the real sandbox, permissions and API behavior are only checked
there.

## License

[Apache License 2.0](LICENSE)
