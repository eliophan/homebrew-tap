class Pillbox < Formula
  desc "Show local coding agent activity in the macOS menu bar"
  homepage "https://github.com/eliophan/pillbox"
  url "https://github.com/eliophan/pillbox/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "93804b318796ad6c3ffa6833be3bc6e666e2904f412a50f037b8e0d2f3094315"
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
