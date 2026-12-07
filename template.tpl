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
  "displayName": "Vemetric (unofficial)",
  "categories": [
    "ANALYTICS"
  ],
  "brand": {
    "id": "mbaersch",
    "displayName": "mbaersch",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABABAMAAABYR2ztAAAAMFBMVEUAAACRavughv57d/6eY/yMYvmklf+RbPsAAP9/OP+ghv+hhv//AP////9+SfZ9SPas3OxtAAAAEHRSTlMA/fwGDl0VoAEDZKMBAaLlmkeJLQAAAxxJREFUeNqVlU9sFFUcxz8zb3a6Q7pkNwa9iIFHLIYCHVJjCLWwwJmzJ8oGDZLiAbiYYII1MehBzB48GENig0c9KJC0nNgEwq062IPlAA4acYgIIzTdle3uepiZ3ffebkl8l3lvft98f3/e7/d9MGCJMs9d5xDHhp9jH8e9OOqubRdMX5LbRHa0+hEn5sC50+rijXX+1Tngs1+i9Gxr1oPwTR2gURzkvbCbCgVXSikrtQH2jyscEwHBV1KOijWyk7MOcFSO9GeZf4c9l6QcLZcRXNwS9CXvMy2llHLEreG7fSHc9J1vZbJmgYpisgDGF9wLM+kPb0MciAW/C7CBtxemv8vs1O8vzrR8g+HEnOrv7JZJ3cXi0vtaQF6uqvSDgxh/WY+43tyonGxaP5o550Y0AO/NGICO3h4Ub8c6oB13NMBfD4wGPD8UaC50SqCBHsO6Zwbgy01GqcunT2p1WGrpDDT0IJuqHQuofRQqEKu9KTAYDt7UGPS5swHR1soUz5ou8h98rvx58ddnYj/23wAL6XX7B75Wru/UGZXBASj+pBbaFvbpdLs4nzAUbiiBHakt7s3SGIsDG2DldYUh4HA2d87TIHGh3cb1VnFXup0Is/H393dTcx5hFbJtqzvdYa8MXlczJnZ09WH+h0wOmJJvNZODc+vPLE3GnXUZIIyDzVkEQU9AznZdPKyRtINzOehp1HCj0BfjvjDoSdDyaqXX0UIlyESs/G+ax1T93XYEMDkUqSJWzjom5PuiSpAxXP8jl2yKn87fAph8KdSEVKSRuU+aFADn8aquk61r6beZcE68iaG0Y1YIYF+ZuhuB8/NdExBZEcDefPQghEk3MsXcS8R3LP7iUHqNJmB1GHAfWtZwt4iamIsOQPscNjhXjekGWN5eAdofbt8DE5/QD+B4CBxuVIo4V08OAkQxEOxerukEyoAMlUqlC16u9II3+C1zcqXSBk+sL/lVzNlM3gMrj72y1fptpb7Gc1i9Vwr96j2DQFn+rn/yVe93M4Leq7e0fudrcWfj1jVfXI9XvAHvaI+hI97oQIv/u/4Dh9Phi21CY0UAAAAASUVORK5CYII="
  },
  "description": "Unofficial Vemetric tag: loads Vemetric with optional consent check and tracking options. Uses Vemetric API (identify, update / reset user, pageview, events with user data).",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "CHECKBOX",
    "name": "initEnabled",
    "checkboxText": "Initialize Vemetric (load script)",
    "simpleValueType": true,
    "defaultValue": false,
    "help": "Fire once per page, as early as possible, e.g. on 'Initialization - All Pages'. Firing it again is safe: script is only loaded once."
  },
  {
    "type": "GROUP",
    "name": "initGroup",
    "displayName": "Initialization",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "token",
        "displayName": "Project token",
        "simpleValueType": true,
        "valueHint": "e.g. a1B2c3D4e5F6g7H8",
        "help": "data-token of your Vemetric snippet.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "GROUP",
        "name": "consentGroup",
        "displayName": "Consent",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "RADIO",
            "name": "consentMode",
            "displayName": "Consent check",
            "radioItems": [
              {
                "value": "none",
                "displayValue": "None (consent is handled by triggers or GTM's built-in consent checks)"
              },
              {
                "value": "gcm",
                "displayValue": "Read from Google Consent Mode"
              },
              {
                "value": "manual",
                "displayValue": "Set manually (e.g. from a variable)"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "none",
            "help": "Without consent no script is loaded. Vemetric has no stop method: after a revoke, calls of this template are dropped, automatic tracking stays active until next page load."
          },
          {
            "type": "SELECT",
            "name": "gcmConsentType",
            "displayName": "Consent type",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "analytics_storage",
                "displayValue": "analytics_storage"
              },
              {
                "value": "ad_storage",
                "displayValue": "ad_storage"
              },
              {
                "value": "functionality_storage",
                "displayValue": "functionality_storage"
              },
              {
                "value": "personalization_storage",
                "displayValue": "personalization_storage"
              },
              {
                "value": "security_storage",
                "displayValue": "security_storage"
              },
              {
                "value": "ad_user_data",
                "displayValue": "ad_user_data"
              },
              {
                "value": "ad_personalization",
                "displayValue": "ad_personalization"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "analytics_storage",
            "help": "If consent is granted later on same page, Vemetric is loaded via consent listener.",
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "gcm",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "manualConsent",
            "displayName": "Consent granted",
            "simpleValueType": true,
            "valueHint": "{{Vemetric Consent}}",
            "help": "Treated as granted for true, 1, \"true\", \"granted\" or \"yes\". To react to a later consent decision, fire this tag again (e.g. on a CMP's consent event).",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "manual",
                "type": "EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "trackingGroup",
        "displayName": "Automatic tracking",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "trackPageViews",
            "checkboxText": "Track pageviews",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "trackPageViews: initial pageview and history changes in single page apps."
          },
          {
            "type": "CHECKBOX",
            "name": "trackOutboundLinks",
            "checkboxText": "Track outbound links",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "trackOutboundLinks"
          },
          {
            "type": "CHECKBOX",
            "name": "trackDataAttributes",
            "checkboxText": "Track clicks on data-vmtrc elements",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "trackDataAttributes: event name from data-vmtrc, event data from data-vmtrc-* attributes."
          },
          {
            "type": "TEXT",
            "name": "allowCookies",
            "displayName": "Allow cookies",
            "simpleValueType": true,
            "valueHint": "{{Cookie Consent}}",
            "help": "allowCookies: true for true, 1, \"true\", \"granted\" or \"yes\", e.g. from a variable. Empty: no cookies, users are only recognized within a session. Read once on load."
          },
          {
            "type": "SIMPLE_TABLE",
            "name": "maskPaths",
            "displayName": "Masked paths",
            "help": "maskPaths: matching paths are replaced by the pattern, * matches one path segment, e.g. /users/*/orders.",
            "simpleTableColumns": [
              {
                "defaultValue": "",
                "displayName": "Path pattern",
                "name": "path",
                "type": "TEXT",
                "valueValidators": [
                  {
                    "type": "NON_EMPTY"
                  }
                ]
              }
            ],
            "newRowButtonText": "Add path"
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "advancedGroup",
        "displayName": "Advanced",
        "groupStyle": "ZIPPY_CLOSED",
        "subParams": [
          {
            "type": "TEXT",
            "name": "host",
            "displayName": "API host",
            "simpleValueType": true,
            "valueHint": "https://hub.vemetric.com",
            "help": "host: own proxy, as URL or as path on same domain (e.g. /vmtrc). Empty: hub.vemetric.com.",
            "valueValidators": [
              {
                "type": "REGEX",
                "args": [
                  "^\\s*(https://\\S+|/\\S*|\\{\\{.+\\}\\})?\\s*$"
                ],
                "errorMessage": "https:// URL or path starting with /."
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "scriptUrl",
            "displayName": "Script URL",
            "simpleValueType": true,
            "valueHint": "https://cdn.vemetric.com/main.js",
            "help": "Empty: https://cdn.vemetric.com/main.js. Another URL also has to be added to permission 'Injects scripts' of this template."
          },
          {
            "type": "CHECKBOX",
            "name": "allowLocalhost",
            "checkboxText": "Track on localhost",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "allowLocalhost: for tests on a local server."
          }
        ]
      }
    ],
    "enablingConditions": [
      {
        "paramName": "initEnabled",
        "paramValue": true,
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "actionsGroup",
    "displayName": "Actions",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "userEnabled",
        "checkboxText": "User",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "vemetric.identify / updateUser / resetUser"
      },
      {
        "type": "GROUP",
        "name": "grpUser",
        "displayName": "",
        "groupStyle": "NO_ZIPPY",
        "subParams": [
          {
            "type": "RADIO",
            "name": "userAction",
            "displayName": "Action",
            "radioItems": [
              {
                "value": "identify",
                "displayValue": "Identify"
              },
              {
                "value": "update",
                "displayValue": "Update user data"
              },
              {
                "value": "reset",
                "displayValue": "Reset user (logout)"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "identify"
          },
          {
            "type": "TEXT",
            "name": "userIdentifier",
            "displayName": "Identifier",
            "simpleValueType": true,
            "valueHint": "{{User ID}}",
            "help": "Unique user ID. Avoid names or email addresses.",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "enablingConditions": [
              {
                "paramName": "userAction",
                "paramValue": "identify",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "identifyAllowCookies",
            "displayName": "Allow cookies for identified user",
            "simpleValueType": true,
            "valueHint": "{{Cookie Consent}}",
            "help": "allowCookies for this identify call: true for true, 1, \"true\", \"granted\" or \"yes\". Applies even if cookies are not allowed in initialization.",
            "enablingConditions": [
              {
                "paramName": "userAction",
                "paramValue": "identify",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "userDisplayName",
            "displayName": "Display name",
            "simpleValueType": true,
            "help": "Shown in Vemetric user list.",
            "enablingConditions": [
              {
                "paramName": "userAction",
                "paramValue": "reset",
                "type": "NOT_EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "userAvatarUrl",
            "displayName": "Avatar URL",
            "simpleValueType": true,
            "valueHint": "https://example.com/avatar.png",
            "enablingConditions": [
              {
                "paramName": "userAction",
                "paramValue": "reset",
                "type": "NOT_EQUALS"
              }
            ]
          },
          {
            "type": "SIMPLE_TABLE",
            "name": "userSet",
            "displayName": "Set user data",
            "simpleTableColumns": [
              {
                "defaultValue": "",
                "displayName": "Key",
                "name": "key",
                "type": "TEXT",
                "valueValidators": [
                  {
                    "type": "NON_EMPTY"
                  }
                ]
              },
              {
                "defaultValue": "",
                "displayName": "Value",
                "name": "value",
                "type": "TEXT"
              }
            ],
            "newRowButtonText": "Add property",
            "enablingConditions": [
              {
                "paramName": "userAction",
                "paramValue": "reset",
                "type": "NOT_EQUALS"
              }
            ]
          },
          {
            "type": "SIMPLE_TABLE",
            "name": "userSetOnce",
            "displayName": "Set user data once (keeps existing values)",
            "simpleTableColumns": [
              {
                "defaultValue": "",
                "displayName": "Key",
                "name": "key",
                "type": "TEXT",
                "valueValidators": [
                  {
                    "type": "NON_EMPTY"
                  }
                ]
              },
              {
                "defaultValue": "",
                "displayName": "Value",
                "name": "value",
                "type": "TEXT"
              }
            ],
            "newRowButtonText": "Add property",
            "enablingConditions": [
              {
                "paramName": "userAction",
                "paramValue": "reset",
                "type": "NOT_EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "userUnset",
            "displayName": "Unset user data",
            "simpleValueType": true,
            "valueHint": "plan, company",
            "help": "Keys to remove, comma separated.",
            "enablingConditions": [
              {
                "paramName": "userAction",
                "paramValue": "reset",
                "type": "NOT_EQUALS"
              }
            ]
          }
        ],
        "enablingConditions": [
          {
            "paramName": "userEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "pageviewEnabled",
        "checkboxText": "Track pageview",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "vemetric.trackPageView: for single page apps without automatic pageviews. Repeated calls for same URL are ignored."
      },
      {
        "type": "CHECKBOX",
        "name": "eventEnabled",
        "checkboxText": "Track event",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "vemetric.trackEvent"
      },
      {
        "type": "TEXT",
        "name": "eventName",
        "displayName": "Event name",
        "simpleValueType": true,
        "valueHint": "e.g. signup",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "eventEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "eventData",
        "displayName": "Event data",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property",
        "enablingConditions": [
          {
            "paramName": "eventEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "eventBeacon",
        "checkboxText": "Send as beacon",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "For events right before leaving page, e.g. on link clicks.",
        "enablingConditions": [
          {
            "paramName": "eventEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "grpEventUserData",
        "displayName": "",
        "groupStyle": "NO_ZIPPY",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "eventUserDataEnabled",
            "checkboxText": "Update user data with event",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "userData of trackEvent"
          },
          {
            "type": "SIMPLE_TABLE",
            "name": "eventUserSet",
            "displayName": "Set user data",
            "simpleTableColumns": [
              {
                "defaultValue": "",
                "displayName": "Key",
                "name": "key",
                "type": "TEXT",
                "valueValidators": [
                  {
                    "type": "NON_EMPTY"
                  }
                ]
              },
              {
                "defaultValue": "",
                "displayName": "Value",
                "name": "value",
                "type": "TEXT"
              }
            ],
            "newRowButtonText": "Add property",
            "enablingConditions": [
              {
                "paramName": "eventUserDataEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "SIMPLE_TABLE",
            "name": "eventUserSetOnce",
            "displayName": "Set user data once (keeps existing values)",
            "simpleTableColumns": [
              {
                "defaultValue": "",
                "displayName": "Key",
                "name": "key",
                "type": "TEXT",
                "valueValidators": [
                  {
                    "type": "NON_EMPTY"
                  }
                ]
              },
              {
                "defaultValue": "",
                "displayName": "Value",
                "name": "value",
                "type": "TEXT"
              }
            ],
            "newRowButtonText": "Add property",
            "enablingConditions": [
              {
                "paramName": "eventUserDataEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "eventUserUnset",
            "displayName": "Unset user data",
            "simpleValueType": true,
            "valueHint": "plan, company",
            "help": "Keys to remove, comma separated.",
            "enablingConditions": [
              {
                "paramName": "eventUserDataEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ],
        "enablingConditions": [
          {
            "paramName": "eventEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ],
    "help": "Actions run in this order: user, pageview, event. Identify completes asynchronously: events of same tag are not yet assigned to user. Actions are buffered while Vemetric is loading. Without consent or before the init tag has fired they are dropped: use tag sequencing if an action tag can fire before the init tag."
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const addConsentListener = require('addConsentListener');
const callInWindow = require('callInWindow');
const copyFromWindow = require('copyFromWindow');
const getType = require('getType');
const injectScript = require('injectScript');
const isConsentGranted = require('isConsentGranted');
const logToConsole = require('logToConsole');
const makeString = require('makeString');
const Object = require('Object');
const setInWindow = require('setInWindow');
const templateStorage = require('templateStorage');

const LOG_PREFIX = '[Vemetric tag]';
const DEFAULT_SCRIPT_URL = 'https://cdn.vemetric.com/main.js';

// templateStorage is shared by all tags of this template on a page. It keeps
// loading and consent state across tag executions.
const KEY_REQUESTED = 'scriptRequested';
const KEY_LOADED = 'scriptLoaded';
const KEY_OPTIONS = 'options';
const KEY_BUFFER = 'buffer';
const KEY_LISTENER = 'consentListener';
const KEY_STOPPED = 'stoppedByConsent';

let hasError = false;

/* ---------- helpers ---------- */

function log(msg, value) {
  if (value === undefined) {
    logToConsole(LOG_PREFIX + ' ' + msg);
  } else {
    logToConsole(LOG_PREFIX + ' ' + msg, value);
  }
}

function fail(msg, value) {
  hasError = true;
  log('ERROR: ' + msg, value);
}

// makeString() turns undefined into "undefined"; empty fields must stay empty.
function str(value) {
  return value === undefined || value === null ? '' : makeString(value);
}

function isSet(value) {
  return str(value).trim() !== '';
}

// For consent and cookie fields, usually filled with a variable.
function isTruthy(value) {
  if (value === true || value === 1) return true;
  const s = str(value).trim().toLowerCase();
  return s === 'true' || s === 'granted' || s === '1' || s === 'yes';
}

// Values from variables keep their type (string, number, boolean, object).
function tableToObject(rows) {
  const result = {};
  (rows || []).forEach(function (row) {
    const key = str(row.key).trim();
    if (key === '') return;
    result[key] = row.value === undefined || row.value === null ? '' : row.value;
  });
  return result;
}

function splitList(value) {
  return str(value).split(',')
    .map(function (s) { return s.trim(); })
    .filter(function (s) { return s !== ''; });
}

function hasKeys(obj) {
  return Object.keys(obj).length > 0;
}

/* ---------- Vemetric calls ---------- */

// main.js defines window.vmtrc(method, ...args); the official snippet defines a queueing stub.
function isReady() {
  return getType(copyFromWindow('vmtrc')) === 'function';
}

function invoke(method, args) {
  const a = args || [];
  if (a.length === 0) {
    callInWindow('vmtrc', method);
  } else if (a.length === 1) {
    callInWindow('vmtrc', method, a[0]);
  } else {
    callInWindow('vmtrc', method, a[0], a[1]);
  }
}

function callVemetric(method, args) {
  const a = args || [];
  if (templateStorage.getItem(KEY_STOPPED)) {
    log(method + '() dropped: consent revoked', a);
    return;
  }
  if (templateStorage.getItem(KEY_REQUESTED) && !templateStorage.getItem(KEY_LOADED)) {
    const buffer = templateStorage.getItem(KEY_BUFFER) || [];
    buffer.push({ method: method, args: a });
    templateStorage.setItem(KEY_BUFFER, buffer);
    log(method + '() buffered until Vemetric is loaded', a);
    return;
  }
  // Calls are only buffered while an init is loading; earlier ones would be
  // replayed after a later consent.
  if (!templateStorage.getItem(KEY_REQUESTED) || !isReady()) {
    log(method + '() dropped: Vemetric not initialized (no consent or init tag not fired yet)', a);
    return;
  }
  invoke(method, a);
  log(method + '() called', a);
}

function flushBuffer() {
  const buffer = templateStorage.getItem(KEY_BUFFER) || [];
  templateStorage.setItem(KEY_BUFFER, []);
  if (templateStorage.getItem(KEY_STOPPED)) {
    if (buffer.length > 0) log('consent revoked while loading: buffered calls dropped', buffer.length);
    return;
  }
  buffer.forEach(function (entry) {
    invoke(entry.method, entry.args);
    log('buffered ' + entry.method + '() called', entry.args);
  });
}

/* ---------- initialization ---------- */

function buildOptions() {
  const options = {
    token: str(data.token).trim(),
    trackPageViews: data.trackPageViews !== false,
    trackOutboundLinks: data.trackOutboundLinks !== false,
    trackDataAttributes: data.trackDataAttributes !== false,
    allowCookies: isTruthy(data.allowCookies),
    allowLocalhost: data.allowLocalhost === true
  };
  if (isSet(data.host)) options.host = str(data.host).trim();
  const maskPaths = (data.maskPaths || [])
    .map(function (row) { return str(row.path).trim(); })
    .filter(function (p) { return p !== ''; });
  if (maskPaths.length > 0) options.maskPaths = maskPaths;
  return options;
}

function scriptUrl() {
  return isSet(data.scriptUrl) ? str(data.scriptUrl).trim() : DEFAULT_SCRIPT_URL;
}

function load(done) {
  if (!templateStorage.getItem(KEY_REQUESTED)) {
    if (isReady()) {
      log('Vemetric was already loaded by other code: init skipped');
      templateStorage.setItem(KEY_REQUESTED, true);
      templateStorage.setItem(KEY_LOADED, true);
      done(true);
      return;
    }
    const options = buildOptions();
    // main.js reads window.vmtrcOptions when its script tag has no data attributes.
    setInWindow('vmtrcOptions', options, true);
    templateStorage.setItem(KEY_OPTIONS, options);
    templateStorage.setItem(KEY_REQUESTED, true);
    log('Vemetric configured', options);
  }
  const url = scriptUrl();
  // Cache token: script is only injected once per page.
  injectScript(url, function () {
    if (!templateStorage.getItem(KEY_LOADED)) {
      templateStorage.setItem(KEY_LOADED, true);
      log('script loaded', url);
      flushBuffer();
    }
    done(true);
  }, function () {
    log('ERROR: script could not be loaded', url);
    done(false);
  }, url);
}

function revokeConsent() {
  if (!templateStorage.getItem(KEY_REQUESTED) || templateStorage.getItem(KEY_STOPPED)) return;
  templateStorage.setItem(KEY_STOPPED, true);
  if (!templateStorage.getItem(KEY_LOADED)) {
    // Without a token main.js does not initialize.
    setInWindow('vmtrcOptions', { token: '' }, true);
    log('consent revoked while loading: Vemetric will not be initialized');
  } else {
    // The SDK has no stop method: its own automatic tracking stays active until next page load.
    log('consent revoked: Vemetric calls of this template are dropped');
  }
}

function grantConsent(done) {
  const finished = done || function () {};
  if (!templateStorage.getItem(KEY_STOPPED)) {
    load(finished);
    return;
  }
  templateStorage.setItem(KEY_STOPPED, false);
  const options = templateStorage.getItem(KEY_OPTIONS);
  if (!templateStorage.getItem(KEY_LOADED)) {
    if (options) setInWindow('vmtrcOptions', options, true);
    log('consent granted again while loading');
    load(finished);
    return;
  }
  // Initializes Vemetric if consent was revoked while loading; no-op if already initialized.
  if (options && isReady()) callInWindow('vmtrc', 'init', options);
  log('consent granted again: tracking resumes');
  finished(true);
}

function hasConsent() {
  if (data.consentMode === 'gcm') return isConsentGranted(data.gcmConsentType);
  if (data.consentMode === 'manual') return isTruthy(data.manualConsent);
  return true;
}

function startInit(done) {
  if (str(data.token).trim().length < 3) {
    fail('project token is missing');
    done(false);
    return;
  }
  if (data.consentMode === 'gcm' && !templateStorage.getItem(KEY_LISTENER)) {
    templateStorage.setItem(KEY_LISTENER, true);
    addConsentListener(data.gcmConsentType, function (consentType, granted) {
      if (granted) {
        grantConsent();
      } else {
        revokeConsent();
      }
    });
  }
  if (hasConsent()) {
    grantConsent(done);
  } else {
    log('no consent: Vemetric not loaded');
    revokeConsent();
    done(true);
  }
}

/* ---------- actions ---------- */

// {set, setOnce, unset} for identify, updateUser and trackEvent.
function userData(prefix) {
  const result = {};
  const set = tableToObject(data[prefix + 'Set']);
  if (hasKeys(set)) result.set = set;
  const setOnce = tableToObject(data[prefix + 'SetOnce']);
  if (hasKeys(setOnce)) result.setOnce = setOnce;
  const unset = splitList(data[prefix + 'Unset']);
  if (unset.length > 0) result.unset = unset;
  return result;
}

function userAction() {
  const action = data.userAction;
  if (action === 'reset') {
    callVemetric('resetUser');
    return;
  }
  const props = {};
  if (isSet(data.userDisplayName)) props.displayName = str(data.userDisplayName).trim();
  if (isSet(data.userAvatarUrl)) props.avatarUrl = str(data.userAvatarUrl).trim();
  const ud = userData('user');

  if (action === 'update') {
    if (ud.set) props.set = ud.set;
    if (ud.setOnce) props.setOnce = ud.setOnce;
    if (ud.unset) props.unset = ud.unset;
    if (!hasKeys(props)) {
      fail('updateUser skipped: no user data');
      return;
    }
    callVemetric('updateUser', [props]);
    return;
  }

  if (!isSet(data.userIdentifier)) {
    fail('identify skipped: identifier is required');
    return;
  }
  props.identifier = str(data.userIdentifier).trim();
  if (hasKeys(ud)) props.data = ud;
  if (isTruthy(data.identifyAllowCookies)) props.allowCookies = true;
  callVemetric('identify', [props]);
}

function runActions() {
  if (data.userEnabled) userAction();

  if (data.pageviewEnabled) callVemetric('trackPageView');

  if (data.eventEnabled) {
    if (!isSet(data.eventName)) {
      fail('trackEvent skipped: event name is required');
    } else {
      const props = {};
      const eventData = tableToObject(data.eventData);
      if (hasKeys(eventData)) props.eventData = eventData;
      if (data.eventUserDataEnabled) {
        const ud = userData('eventUser');
        if (hasKeys(ud)) props.userData = ud;
      }
      if (data.eventBeacon) props.beacon = true;
      const args = [str(data.eventName).trim()];
      if (hasKeys(props)) args.push(props);
      callVemetric('trackEvent', args);
    }
  }
}

/* ---------- main ---------- */

// Init first, so actions of the same tag are buffered while the script loads.
let initResult;
let actionsDone = false;

function finish() {
  if (initResult === undefined || !actionsDone) return;
  if (initResult && !hasError) {
    data.gtmOnSuccess();
  } else {
    data.gtmOnFailure();
  }
}

if (data.initEnabled) {
  startInit(function (success) {
    initResult = success;
    finish();
  });
} else {
  initResult = true;
}

runActions();
actionsDone = true;
finish();


___WEB_PERMISSIONS___

[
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
  },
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
                    "string": "vmtrcOptions"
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
                    "string": "vmtrc"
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
                "string": "https://cdn.vemetric.com/main.js"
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
                    "string": "functionality_storage"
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
                    "string": "personalization_storage"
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
                    "string": "security_storage"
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
                    "string": "ad_user_data"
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
                    "string": "ad_personalization"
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
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Init sets vmtrcOptions and loads script
  code: |-
    let finishLoad;
    mock('injectScript', function (url, onSuccess, onFailure, cacheToken) {
      injected.push(url);
      finishLoad = onSuccess;
    });

    runCode(initData);

    assertThat(injected).isEqualTo(['https://cdn.vemetric.com/main.js']);
    assertThat(win.vmtrcOptions).isEqualTo(defaultOptions);
    assertApi('gtmOnSuccess').wasNotCalled();
    finishLoad();
    assertApi('gtmOnSuccess').wasCalled();
- name: Script reads options on load
  code: |-
    runCode(initData);

    assertThat(sdkInits).isEqualTo([defaultOptions]);
    assertApi('gtmOnSuccess').wasCalled();
- name: Tracking options, host, mask paths and script URL
  code: |-
    initData.trackPageViews = false;
    initData.trackOutboundLinks = false;
    initData.trackDataAttributes = false;
    initData.allowCookies = 'granted';
    initData.allowLocalhost = true;
    initData.host = ' /vmtrc ';
    initData.maskPaths = [{path: '/users/*'}, {path: ' '}, {path: '/orders/*/items'}];
    initData.scriptUrl = 'https://example.com/vm.js';

    runCode(initData);

    assertThat(injected).isEqualTo(['https://example.com/vm.js']);
    assertThat(sdkInits).isEqualTo([{token: 'oylNWiM3OzVxmEqz', trackPageViews: false,
      trackOutboundLinks: false, trackDataAttributes: false, allowCookies: true, allowLocalhost: true,
      host: '/vmtrc', maskPaths: ['/users/*', '/orders/*/items']}]);
- name: Cookie fields accept variable values
  code: |-
    initData.allowCookies = 'denied';
    runCode(initData);
    runCode({userEnabled: true, userAction: 'identify', userIdentifier: 'u-1', identifyAllowCookies: 'false'});
    runCode({userEnabled: true, userAction: 'identify', userIdentifier: 'u-2', identifyAllowCookies: true});

    assertThat(sdkInits[0].allowCookies).isEqualTo(false);
    assertThat(calls).isEqualTo([['identify', {identifier: 'u-1'}],
      ['identify', {identifier: 'u-2', allowCookies: true}]]);
- name: Script load error fails tag
  code: |-
    mock('injectScript', function (url, onSuccess, onFailure) {
      onFailure();
    });

    runCode(initData);

    assertApi('gtmOnFailure').wasCalled();
- name: Missing token fails tag
  code: |-
    initData.token = ' ';

    runCode(initData);

    assertThat(injected).isEqualTo([]);
    assertApi('gtmOnFailure').wasCalled();
- name: Actions are buffered while loading and run in documented order
  code: |-
    let finishLoad;
    mock('injectScript', function (url, onSuccess) {
      injected.push(url);
      finishLoad = onSuccess;
    });
    initData.eventEnabled = true;
    initData.eventName = 'signup';
    initData.eventData = [{key: 'plan', value: 'pro'}, {key: 'seats', value: 3}];
    initData.pageviewEnabled = true;
    initData.userEnabled = true;
    initData.userAction = 'identify';
    initData.userIdentifier = ' u-1 ';

    runCode(initData);
    runCode({eventEnabled: true, eventName: 'other tag'});
    assertThat(calls).isEqualTo([]);

    simulateScript();
    finishLoad();
    assertThat(calls).isEqualTo([
      ['identify', {identifier: 'u-1'}],
      ['trackPageView'],
      ['trackEvent', 'signup', {eventData: {plan: 'pro', seats: 3}}],
      ['trackEvent', 'other tag']
    ]);
    assertApi('gtmOnSuccess').wasCalled();
- name: Actions after load call vmtrc directly
  code: |-
    runCode(initData);
    runCode({pageviewEnabled: true});

    assertThat(calls).isEqualTo([['trackPageView']]);
- name: Actions before init are dropped
  code: |-
    runCode({eventEnabled: true, eventName: 'early'});
    runCode(initData);

    assertThat(calls).isEqualTo([]);
    assertThat(sdkInits).isEqualTo([defaultOptions]);
- name: Identify with user data and cookies
  code: |-
    runCode(initData);
    runCode({userEnabled: true, userAction: 'identify', userIdentifier: 'u-1', userDisplayName: 'Max',
      userAvatarUrl: 'https://example.com/a.png', userSet: [{key: 'plan', value: 'pro'}],
      userSetOnce: [{key: 'firstSeen', value: '2026-12-06'}], userUnset: 'trial, , coupon',
      identifyAllowCookies: '1'});

    assertThat(calls).isEqualTo([['identify', {displayName: 'Max', avatarUrl: 'https://example.com/a.png',
      identifier: 'u-1', data: {set: {plan: 'pro'}, setOnce: {firstSeen: '2026-12-06'},
      unset: ['trial', 'coupon']}, allowCookies: true}]]);
- name: Update and reset user
  code: |-
    runCode(initData);
    runCode({userEnabled: true, userAction: 'update', userDisplayName: 'Max',
      userSet: [{key: 'plan', value: 'pro'}], userUnset: 'trial'});
    runCode({userEnabled: true, userAction: 'reset'});

    assertThat(calls).isEqualTo([
      ['updateUser', {displayName: 'Max', set: {plan: 'pro'}, unset: ['trial']}],
      ['resetUser']
    ]);
- name: Event with user data and beacon
  code: |-
    runCode(initData);
    runCode({eventEnabled: true, eventName: 'download', eventData: [], eventBeacon: true,
      eventUserDataEnabled: true, eventUserSet: [{key: 'downloads', value: 1}], eventUserSetOnce: [],
      eventUserUnset: ''});

    assertThat(calls).isEqualTo([['trackEvent', 'download', {userData: {set: {downloads: 1}},
      beacon: true}]]);
- name: Invalid input is skipped and fails tag
  code: |-
    runCode(initData);
    runCode({userEnabled: true, userAction: 'identify', userIdentifier: '', eventEnabled: true,
      eventName: ' ', pageviewEnabled: true});
    runCode({userEnabled: true, userAction: 'update'});

    assertThat(calls).isEqualTo([['trackPageView']]);
    assertApi('gtmOnFailure').wasCalled();
- name: GCM without consent does not load, consent granted later loads
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    initData.eventEnabled = true;
    initData.eventName = 'before consent';
    let listener;
    mock('isConsentGranted', function (type) {
      return false;
    });
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    assertThat(injected).isEqualTo([]);
    assertApi('gtmOnSuccess').wasCalled();

    listener('analytics_storage', true);
    assertThat(injected).isEqualTo(['https://cdn.vemetric.com/main.js']);
    assertThat(sdkInits).isEqualTo([defaultOptions]);
    assertThat(calls).isEqualTo([]);
- name: Manual consent false does not load
  code: |-
    initData.consentMode = 'manual';
    initData.manualConsent = 'denied';

    runCode(initData);

    assertThat(injected).isEqualTo([]);
    assertThat(win.vmtrcOptions).isEqualTo(undefined);
- name: Revoked consent drops actions, granted again resumes them
  code: |-
    initData.consentMode = 'manual';
    initData.manualConsent = true;
    runCode(initData);

    initData.manualConsent = false;
    runCode(initData);
    runCode({pageviewEnabled: true});
    assertThat(calls).isEqualTo([]);

    initData.manualConsent = 'granted';
    runCode(initData);
    runCode({pageviewEnabled: true});
    assertThat(calls).isEqualTo([['trackPageView']]);
    assertThat(sdkInits).isEqualTo([defaultOptions]);
- name: Consent revoked while loading prevents init and drops buffered actions
  code: |-
    let finishLoad;
    mock('injectScript', function (url, onSuccess) {
      injected.push(url);
      finishLoad = onSuccess;
    });
    initData.consentMode = 'manual';
    initData.manualConsent = true;
    initData.pageviewEnabled = true;
    runCode(initData);

    runCode({initEnabled: true, token: initData.token, consentMode: 'manual', manualConsent: false});
    simulateScript();
    finishLoad();

    assertThat(sdkInits).isEqualTo([]);
    assertThat(calls).isEqualTo([]);
- name: Consent granted again after revoke while loading initializes Vemetric
  code: |-
    let finishLoad;
    mock('injectScript', function (url, onSuccess) {
      injected.push(url);
      finishLoad = onSuccess;
    });
    initData.consentMode = 'manual';
    initData.manualConsent = true;
    runCode(initData);
    initData.manualConsent = false;
    runCode(initData);
    simulateScript();
    finishLoad();
    assertThat(sdkInits).isEqualTo([]);

    initData.manualConsent = true;
    runCode(initData);
    runCode({pageviewEnabled: true});

    assertThat(sdkInits).isEqualTo([defaultOptions]);
    assertThat(calls).isEqualTo([['trackPageView']]);
- name: Vemetric loaded by other code is used directly
  code: |-
    win.vmtrcOptions = {token: 'other'};
    simulateScript();
    runCode(initData);
    runCode({pageviewEnabled: true});

    assertThat(injected).isEqualTo([]);
    assertThat(win.vmtrcOptions).isEqualTo({token: 'other'});
    assertThat(calls).isEqualTo([['trackPageView']]);
setup: |-
  // templateStorage is shared per page; every scenario starts without state
  const templateStorage = require('templateStorage');
  templateStorage.clear();

  let win = {};
  let injected = [];
  let calls = [];
  let sdkInits = [];

  const initData = {
    initEnabled: true,
    token: 'oylNWiM3OzVxmEqz',
    consentMode: 'none',
    trackPageViews: true,
    trackOutboundLinks: true,
    trackDataAttributes: true,
    allowCookies: '',
    allowLocalhost: false
  };

  const defaultOptions = {token: 'oylNWiM3OzVxmEqz', trackPageViews: true, trackOutboundLinks: true,
    trackDataAttributes: true, allowCookies: false, allowLocalhost: false};

  // Mimics main.js: init from window.vmtrcOptions, then window.vmtrc(method, ...args).
  let sdkInitialized = false;
  const sdkInit = function (options) {
    if (sdkInitialized || !options || !options.token || options.token.length < 3) return false;
    sdkInitialized = true;
    sdkInits.push(options);
    return true;
  };
  const simulateScript = function () {
    sdkInit(win.vmtrcOptions);
    win.vmtrc = function (method, a, b) {
      if (method === 'init') return sdkInit(a);
      const call = [method];
      if (a !== undefined) call.push(a);
      if (b !== undefined) call.push(b);
      if (sdkInitialized) calls.push(call);
    };
  };

  mock('setInWindow', function (path, value, override) {
    if (!override && win[path] !== undefined) return false;
    win[path] = value;
    return true;
  });

  mock('copyFromWindow', function (path) {
    return win[path];
  });

  mock('callInWindow', function (path, a, b, c) {
    return win[path](a, b, c);
  });

  mock('injectScript', function (url, onSuccess, onFailure, cacheToken) {
    injected.push(url);
    if (!win.vmtrc) simulateScript();
    onSuccess();
  });


___NOTES___

Created on 07.12.2026, 23:04:30


