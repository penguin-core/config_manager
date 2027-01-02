// This entire Hammerspoon2 config was written by Claude Opus 5.6.
//
// Control + Option + key launches an application, or focuses it if it's already
// running. This needs NO macOS permissions. After editing this file, choose Reload
// Config from the Hammerspoon menu bar icon.

// Control + Option is hardly used by anything except VoiceOver, and each key on its
// own keeps working normally.
const modifiers = ["ctrl", "alt"];

// Key -> bundle ID. To find one, run: osascript -e 'id of app "Safari"'
// The right arrow and A are used further down.
const applications = {
  // Most used: the arrow keys.
  left: "com.superlogical.rex",
  up: "com.apple.Safari",
  down: "org.mozilla.firefox",

  // Finder is always running
  f: "com.apple.finder",

  n: "com.apple.Notes",
  p: "com.apple.Preview",
  c: "com.apple.iCal", // Calendar
  o: "com.microsoft.Outlook",
  t: "com.microsoft.teams2",
  v: "com.microsoft.VSCode",
  z: "org.zotero.zotero",
};

function showMessage(text) {
  hs.ui.alert(text).duration(2).show();
}

async function launchOrFocus(bundleID) {
  if (!(await hs.application.launchOrFocus(bundleID))) {
    showMessage(`Cannot open ${bundleID}`);
  }
}

for (const [key, bundleID] of Object.entries(applications)) {
  hs.hotkey.bind(modifiers, key, () => launchOrFocus(bundleID));
}

// A: remember the current application. Right arrow: launch or focus it.
hs.hotkey.bind(modifiers, "a", () => {
  const app = hs.application.frontmost();
  if (app?.bundleID) {
    hs.userdefaults.set("temporaryApplication", app.bundleID);
    showMessage(`Assigned: ${app.name ?? app.bundleID}`);
  } else {
    showMessage("Cannot assign current application");
  }
});

hs.hotkey.bind(modifiers, "right", () => {
  const bundleID = hs.userdefaults.get("temporaryApplication");
  if (bundleID) {
    launchOrFocus(bundleID);
  } else {
    showMessage("No temporary application assigned");
  }
});
