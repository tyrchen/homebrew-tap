# Homebrew cask of the Sona Mac app, rendered by `make mac-cask` into the tap (do not edit the copy there).
cask "sona" do
  version "0.13.0"
  sha256 "61f9eeef942d8628779400f3f59477b25c228ee5351677618fa6f82c1bc073f8"

  url "https://github.com/tyrchen/homebrew-tap/releases/download/sona-v0.13.0/Sona-0.13.0-arm64.dmg"
  name "Sona"
  desc "Privacy-first local macOS meeting companion and real-time speech transcriber"
  homepage "https://github.com/tyrchen/homebrew-tap"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Sona.app"

  zap trash: [
    "~/Library/Application Support/Sona",
    "~/Library/Preferences/app.cellis.sona.plist",
  ]

  caveats <<~EOS
    On first launch, Sona downloads open-source CPU weights (~28 MB bilingual CAM++ speaker encoder and ~1.2 MB Silero VAD v5) with SHA-256 verification.
    All meeting audio stays 100% in local RAM and is never uploaded or saved to disk.
  EOS
end
