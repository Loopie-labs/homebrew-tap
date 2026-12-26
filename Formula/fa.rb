class Fa < Formula
  desc "Developer CLI for FlightAssistant — upload PX4 .ulg logs and diagnose flights"
  homepage "https://flightassistant.app"
  url "https://registry.npmjs.org/@flightassistant/cli/-/cli-1.7.2.tgz"
  sha256 "20941ec96192fa240f67d0309e40c6b2a4f41966829eb20a0db847753796d58c"
  license "Apache-2.0"
  version "1.7.2"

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
