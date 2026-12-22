class Fa < Formula
  desc "Developer CLI for FlightAssistant — upload PX4 .ulg logs and diagnose flights"
  homepage "https://flightassistant.app"
  url "https://registry.npmjs.org/@flightassistant/cli/-/cli-1.4.0.tgz"
  sha256 "7a075d0719bc1bf54c0ca86fee31d5ffecfd595e082c6143eb56a5c75ff81998"
  license "MIT"
  version "1.4.0"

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
