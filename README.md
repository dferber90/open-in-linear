# Open in Linear

Open a GitHub pull request in the [Linear](https://linear.app) desktop app from the macOS **Services** menu.

These days I find myself reviewing a ton of pull requests using Linear's desktop app as it has the best review experience. But all pull request links open in GitHub by default. So I built this service which allows you to open any GitHub link directly in Linear by simply right-clicking the link, select then **Services**, then **Open In Linear**

<img width="612" height="226" alt="CleanShot 2026-12-01 at 09 09 47" src="https://github.com/user-attachments/assets/631e037a-5995-4fe9-bf47-594bc57e3482" />

## How it works

The service changes this URL:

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
3. Double-click `Open in Linear.workflow`.
4. Select **Install** when macOS asks.
5. Restart your browser if the service does not appear.

## Install with Terminal

Clone the repository and copy the workflow to your Services folder:

```sh
git clone https://github.com/dferber90/open-in-linear.git
cd open-in-linear
mkdir -p "$HOME/Library/Services"
ditto "Open in Linear.workflow" "$HOME/Library/Services/Open in Linear.workflow"
```

Restart your browser after the installation if the service does not appear.

## Use the service

1. Right-click a GitHub pull request link.
2. Select **Services → Open in Linear**.

You can also select a GitHub pull request URL as text and use the service. The workflow ignores other URLs.

## Uninstall

Remove `Open in Linear.workflow` from `~/Library/Services`, and then restart the affected applications.

## License

[MIT](LICENSE)
