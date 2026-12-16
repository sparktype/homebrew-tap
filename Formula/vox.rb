class Vox < Formula
  desc "Local TTS for Codex, Claude Code, Grok, and Gemini CLI"
  homepage "https://github.com/sparktype/debrief"
  url "https://github.com/sparktype/debrief/releases/download/v0.9.0/vox-v0.9.0-arm64.tar.gz"
  sha256 "fb131e56cb4a72305604c4504fa6febf0f03e7b7f15590370ff46b052bf00cf8"

  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on "uv"

  def install
    bin.install "vox"
  end

  def caveats
    <<~EOS
      Prepare the voice runtime and register your coding agents with Vox:
        vox init
        vox install

      If you use debrief, follow the migration guide:
        https://github.com/sparktype/debrief/blob/v0.9.0/README.md#debrief에서-옮기기
    EOS
  end

  test do
    help = shell_output("#{bin}/vox help")
    assert_equal "vox #{version}", help.lines.first.chomp
    assert_match "vox init", help
  end
end
