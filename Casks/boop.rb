cask "boop" do
  version "1.4.0-rs.408"
  sha256 "5785290262f62bf419b408e71c8ae1fb8a4782e2a392c3055b94b176195aa916"

  url "https://github.com/rsniezynski/Boop/releases/download/v#{version}/Boop-#{version}.zip"
  name "Boop"
  desc "Scriptable scratchpad for developers (rsniezynski fork)"
  homepage "https://github.com/rsniezynski/Boop"

  depends_on macos: ">= :mojave"

  app "Boop.app"

  # The build is ad-hoc signed (no Developer ID), so Gatekeeper would refuse to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Boop.app"]
  end

  zap trash: "~/Library/Containers/com.okatbest.boop"
end
