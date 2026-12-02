class Pillbox < Formula
  desc "Show local coding agent activity in the macOS menu bar"
  homepage "https://github.com/eliophan/pillbox"
  url "https://github.com/eliophan/pillbox/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "2700e6bf7a42a25431bfc5d561e86cfa7abcc54eae8c9f811e14edc6a9f3a042"
  license "MIT"

  depends_on macos: :sequoia
  depends_on xcode: ["26.0", :build]

  def install
    system "bash", "Scripts/package-app.sh", buildpath/"package", "--disable-sandbox"
    libexec.install "package/Pillbox.app"
    app_executable = opt_libexec/"Pillbox.app/Contents/MacOS/Pillbox"
    hook_executable = opt_libexec/"Pillbox.app/Contents/MacOS/pillbox-hook"
    (bin/"pillbox").write <<~SH
      #!/bin/bash
      export PILLBOX_HOOK_EXECUTABLE="#{hook_executable}"
      exec "#{app_executable}" "$@"
    SH
  end

  def caveats
    <<~EOS
      Run `pillbox` to start the menu bar app.
      To open Settings while the pill is hidden, reopen #{opt_libexec}/Pillbox.app.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pillbox --version").strip
    system "codesign", "--verify", "--deep", "--strict", libexec/"Pillbox.app"
  end
end
