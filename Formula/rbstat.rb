class Rbstat < Formula
  desc "Dstat-style resource monitor for Linux and macOS"
  homepage "https://github.com/binRick/rbstat"
  license "MIT"

  on_macos do
    depends_on macos: :monterey

    on_arm do
      url "https://github.com/binRick/rbstat/releases/download/v0.2.0/rbstat-0.2.0-darwin-arm64"
      sha256 "1020f1daa49c9e1c620750215e16ae732c26d5675ce3865be6ef491023b2d8d7"
    end
    on_intel do
      url "https://github.com/binRick/rbstat/releases/download/v0.2.0/rbstat-0.2.0-darwin-amd64"
      sha256 "5857e7494ee9903687ef4407e6cb9169e71cbaec5c5af86125ddf2be04d1413d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/binRick/rbstat/releases/download/v0.2.0/rbstat-0.2.0-linux-arm64"
      sha256 "401b80abc395b756880021a492143fffecf9e778426f3e38d67a21c1f6291b8a"
    end
    on_intel do
      url "https://github.com/binRick/rbstat/releases/download/v0.2.0/rbstat-0.2.0-linux-amd64"
      sha256 "48617e30c3b5f114e4e787dd12754cf722ee8b661fdb55c828468504573fbf75"
    end
  end

  def install
    bin.install Dir["rbstat-*"].first => "rbstat"
  end

  test do
    assert_match "rbstat #{version}", shell_output("#{bin}/rbstat --version")
    output = shell_output("#{bin}/rbstat -cml --nocolor 0.1 2")
    assert_match "total-usage", output
    assert_match "memory-usage", output
    refute_match "n/a", output
  end
end
