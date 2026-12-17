class Vox < Formula
  desc "Local TTS for Codex, Claude Code, Grok, and Gemini CLI"
  homepage "https://github.com/sparktype/vox"
  url "https://github.com/sparktype/vox/releases/download/v0.11.0/vox-v0.11.0-arm64.tar.gz"
  sha256 "742a3805f2958b01ac253b12cbc80f830d7bd801a53b9bf25d48ded6353837b8"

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

      After upgrading Vox, run vox install to refresh the hooks and skills.
      Restart your coding agent after setup.

      If you use debrief, follow the migration guide:
        https://github.com/sparktype/vox/blob/v0.11.0/README.md#기존-설치에서-vox로-옮기기
    EOS
  end

  test do
    help = shell_output("#{bin}/vox help")
    assert_equal "vox #{version}", help.lines.first.chomp
    assert_match "vox init", help
  end
end
