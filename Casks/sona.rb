# Homebrew cask of the Sona Mac app, rendered by `make mac-cask` into the tap (do not edit the copy there).
cask "sona" do
  version "0.17.0"
  sha256 "adbce9ed944c5e611bda3b8a8ae90367d3cc61557ce520e24f0728502db516d9"

  url "https://github.com/tyrchen/homebrew-tap/releases/download/sona-v0.17.0/Sona-0.17.0-arm64.dmg"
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
    Sona bundles the local cohere-transcribe Apple Silicon Metal engine out of the box.
    On first launch, Sona downloads open-source weights (Cohere Transcribe ASR, ~28 MB CAM++ speaker encoder, and ~1.2 MB Silero VAD v5) with SHA-256 verification.
    All meeting audio stays 100% in local RAM and is never uploaded or saved to disk.
  EOS
end
