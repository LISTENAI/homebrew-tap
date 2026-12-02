cask "lisem" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.4.8"
  sha256 arm:   "aa9f66cc21362a89cde7c8d47c0bee7f87f67ba06000aaf1c1589d278efccfef",
         intel: "f3ae6fd202c0b0a4e2d4cdd0014412d217eefa523b418ad474699f5ce7f712f6"

  url "https://github.com/LISTENAI/Lisem/releases/download/v#{version}/Lisem-darwin-#{arch}.tar.gz"
  name "Lisem"
  desc "Run and debug firmware for LISTENAI devices"
  homepage "https://github.com/LISTENAI/Lisem"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Lisem.app"
  binary "#{appdir}/Lisem.app/Contents/MacOS/lisem"

  caveats <<~EOS
    Lisem is not notarized. If macOS blocks the first launch, allow it in
    System Settings > Privacy & Security.
  EOS
end
