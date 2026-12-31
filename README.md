# Done Banner

[日本語](README.ja.md)

A macOS banner, with sound, when a Claude Code session in the Claude desktop app finishes while you are in another app. Click it to bring Claude to the front.

Unofficial. Not affiliated with or endorsed by Anthropic.

## Why

I kept missing when Claude had finished, because no notification popped up. So I made one.

The desktop app shows a banner when Claude is waiting for your reply, but not when it has simply finished.

## Install

You need the [Claude desktop app](https://claude.com/download) in `/Applications` and the Command Line Tools (`xcode-select --install`).

Get [this repository](https://github.com/kohei-irohasu/done-banner) and run the installer:

```bash
git clone https://github.com/kohei-irohasu/done-banner.git
cd done-banner
./install.sh
```

The script builds the app from source into `~/Applications`. It does not touch your Claude Code settings: it prints a `Stop` hook for you to add to `~/.claude/settings.json`, and a command that shows a test banner. Choose **Allow** when macOS asks about notifications.

If you closed that question without choosing Allow, macOS does not ask again. Turn on notifications for **Done Banner** in System Settings → Notifications.

## Good to know

- No banner appears while Claude is the frontmost app, even if a different session finishes.
- When Claude ends by asking you something, you may get both the app's own banner and this one.
- Terminal and cloud sessions are not covered.
- Clicking a banner does not open the session itself. The banner shows the folder name, so you can pick it in Claude.

## It may break

The hook uses the `CLAUDE_CODE_HOST_SESSION_ID` environment variable to tell desktop sessions from terminal ones. I did not find it in the documentation, so an app update could change it.

Tested only on macOS 27.3.1 (Apple silicon).

## Uninstall

Remove the hook from `~/.claude/settings.json`, then:

```bash
rm -r ~/Applications/"Done Banner.app"
```

## License

MIT
