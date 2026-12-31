# Homebrew Tap Cask for VOQ (v33r1e/homebrew-tap -> Casks/voq.rb)
# Install: brew install --cask --no-quarantine v33r1e/tap/voq
cask "voq" do
  arch arm: "arm64"

  version "1.0.90"
  sha256 "d69ddd7aa1e60d22e93df3441abc3bb5d2ef5e9d8ecb34d200e263915e7208e3"

  url "https://github.com/v33r1e/voq/releases/download/v#{version}/voq_darwin_#{arch}"
  name "VOQ"
  desc "PQC Nostr/Tor messenger: Opus/Codec2 voice, Matrix-style ASCII video & BBS"
  homepage "https://v33r1e.github.io/voq/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  binary "voq_darwin_#{arch}", target: "voq"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/voq_darwin_#{arch}"],
                   sudo: false
  end

  zap trash: [
    "~/.voq",
    "~/Library/Caches/io.github.v33r1e.voq",
  ]
end
