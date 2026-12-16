cask "vmat-vna" do
  version "0.4.2"
  sha256 "215e61fae8f5972d27a57f1e22397018af28ce5313aea739a7bf6834d199a49b"

  url "https://github.com/matsvandamme/vmat-vna/releases/download/v#{version}/VMAT-VNA-#{version}.zip"
  name "VMAT VNA"
  desc "Control a SYSJOINT NanoVNA-F V2 or NanoVNA-H vector network analyser"
  homepage "https://github.com/matsvandamme/vmat-vna"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "VMAT VNA.app"
  binary "#{appdir}/VMAT VNA.app/Contents/Resources/vna.py", target: "vna"

  zap trash: [
    "~/Library/Application Support/VMAT VNA",
    "~/Library/Application Support/VMAT VNA-Demo",
    "~/Library/Preferences/be.vmat.vna.demo.plist",
    "~/Library/Preferences/be.vmat.vna.plist",
  ]

  caveats <<~EOS
    VMAT VNA is signed without a paid Apple developer certificate. The first
    time you open it, right-click it in Applications and choose Open, then
    Open again.
  EOS
end
