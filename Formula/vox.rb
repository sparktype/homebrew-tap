class Vox < Formula
  desc "Local TTS for Codex, Claude Code, Grok, and Gemini CLI"
  homepage "https://github.com/sparktype/vox"
  url "https://github.com/sparktype/vox/releases/download/v0.15.0/vox-v0.15.0-arm64.tar.gz"
  sha256 "309b8aeaa6517c53debee2a880defc8cc4e647252667d44630f06ba982a993c5"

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

      After upgrading Vox, run vox init (the voice runtime may need new packages)
      and then vox install to refresh the hooks and skills.
      Restart your coding agent after setup.

      If you use debrief, follow the migration guide:
        https://github.com/sparktype/vox/blob/v0.15.0/README.md#migrate-from-debrief
    EOS
  end

  test do
    help = shell_output("#{bin}/vox help")
    assert_equal "vox #{version}", help.lines.first.chomp
    assert_match "vox init", help
  end
end
