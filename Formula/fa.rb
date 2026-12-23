class Fa < Formula
  desc "Developer CLI for FlightAssistant — upload PX4 .ulg logs and diagnose flights"
  homepage "https://flightassistant.app"
  url "https://registry.npmjs.org/@flightassistant/cli/-/cli-1.6.0.tgz"
  sha256 "dba5c407c8d9b2ed8283f3ab8411447616eda0ee167ba70d28565fc3aa32f5c8"
  license "Apache-2.0"
  version "1.6.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fa --version").strip
    assert_match "FlightAssistant CLI", shell_output("#{bin}/flightassistant --help")
  end
end
