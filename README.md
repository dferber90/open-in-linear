# Open in Linear

Open a GitHub pull request in the [Linear](https://linear.app) desktop app from the macOS **Services** menu.

I review many pull requests in the Linear desktop app. However, pull request links open in GitHub by default. This package adds two commands to the macOS Services menu:

- **Open in Linear** accepts a visible GitHub pull request URL.
- **Open Formatted Link in Linear** accepts custom link text with a hidden GitHub URL.

<img width="612" height="226" alt="CleanShot 2026-12-01 at 09 09 47" src="https://github.com/user-attachments/assets/631e037a-5995-4fe9-bf47-594bc57e3482" />

## How it works

The Quick Actions change this URL:

```text
https://github.com/owner/repository/pull/123
```

to this Linear review URL:

```text
https://linear.review/owner/repository/pull/123
```

Linear documents this URL format in its [Reviews documentation](https://linear.app/docs/diffs#open-github-pr-urls-in-linear).

## Requirements

- macOS
- The Linear desktop app
- Linear Reviews configured for the GitHub repository

## Install with Finder

1. Select **Code → Download ZIP** on this repository page.
2. Unzip the downloaded file.
3. Double-click `Open in Linear.workflow` and install it.
4. Double-click `Open Formatted Link in Linear.workflow` and install it.
5. Restart the app that displays the link if the commands do not appear.

## Install with Terminal

Clone the repository and copy the Quick Action to your Services folder:

```sh
git clone https://github.com/dferber90/open-in-linear.git
cd open-in-linear
mkdir -p "$HOME/Library/Services"
ditto "Open in Linear.workflow" "$HOME/Library/Services/Open in Linear.workflow"
ditto "Open Formatted Link in Linear.workflow" "$HOME/Library/Services/Open Formatted Link in Linear.workflow"
```

Restart your browser after the installation if the service does not appear.

## Use the service

For a visible GitHub URL:

1. Select or right-click the URL.
2. Select **Services → Open in Linear**.

For custom link text with a hidden GitHub URL:

1. Select or right-click the link text.
2. Select **Services → Open Formatted Link in Linear**.

The Quick Actions ignore other URLs.

## Uninstall

Remove both workflow files from `~/Library/Services`, and then restart the affected applications.

## License

[MIT](LICENSE)
