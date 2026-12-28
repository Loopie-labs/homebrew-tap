class Fa < Formula
  desc "Developer CLI for FlightAssistant — upload PX4 .ulg logs and diagnose flights"
  homepage "https://flightassistant.app"
  url "https://registry.npmjs.org/@flightassistant/cli/-/cli-1.9.0.tgz"
  sha256 "d93d298f4363e1d01df49b23035e517e493bd2ee34ac985bc319a64b546bb565"
  license "Apache-2.0"
  version "1.9.0"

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
