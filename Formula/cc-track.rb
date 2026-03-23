class CcTrack < Formula
  desc "Local-first CLI tool for analyzing Claude Code usage"
  homepage "https://github.com/kevinWangSheng/cc-track"
  url "https://github.com/kevinWangSheng/cc-track.git",
      tag:      "v0.1.0",
      revision: "15f5e8f"
  license "MIT"
  head "https://github.com/kevinWangSheng/cc-track.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X github.com/shenghuikevin/cc-track/cmd.Version=#{version}"
    system "go", "build", *std_go_args(ldflags:)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cc-track version")
  end
end
