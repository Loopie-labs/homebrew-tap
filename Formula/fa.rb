class Fa < Formula
  desc "Developer CLI for FlightAssistant — upload PX4 .ulg logs and diagnose flights"
  homepage "https://flightassistant.app"
  url "https://registry.npmjs.org/@flightassistant/cli/-/cli-1.7.0.tgz"
  sha256 "2abb3eca6b840bf45e490dfc1d2647f13994b98c521a13eace8380c97c3dc34c"
  license "Apache-2.0"
  version "1.7.0"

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
