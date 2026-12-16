# freender/homebrew-tap

Homebrew casks for apps that have no official cask.

```bash
brew tap freender/tap
brew install --cask goxlr-utility
```

| Cask | App | Notes |
|---|---|---|
| `goxlr-utility` | [GoXLR Utility](https://github.com/GoXLR-on-Linux/goxlr-utility) (Apple Silicon) | A `.pkg`: installing and upgrading need an admin password. Uninstalling keeps profiles and samples. |

`goxlr-utility` follows upstream releases: a daily workflow
(`.github/workflows/bump-goxlr.yml`) points the cask at the latest release and
takes the pkg's sha256 from the digest GitHub records for it.
