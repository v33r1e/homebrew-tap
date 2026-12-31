# VOQ Homebrew Tap

Official Homebrew Tap for [VOQ (Voice Over Quantum)](https://github.com/v33r1e/voq) — serverless post-quantum Nostr/Tor messenger, Opus/Codec2 voice, Matrix-style ASCII video & BBS (GNU GPLv3).

## Install (macOS Apple Silicon)

```bash
brew install --cask v33r1e/tap/voq
```

If macOS Gatekeeper blocks the first launch of the unsigned open-source binary:

```bash
xattr -d com.apple.quarantine "$(readlink -f "$(which voq)")"
```

## Upgrade

```bash
brew upgrade --cask v33r1e/tap/voq
```
