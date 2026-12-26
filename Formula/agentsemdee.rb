class Agentsemdee < Formula
  desc "Terminal viewer for agent configuration files that apply to a directory"
  homepage "https://github.com/dpeckham/agentsemdee"
  url "https://github.com/dpeckham/agentsemdee/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "07e2768afbb882a2eaba402aee0f6d5728bf360ccd0776ae42004e8d00157523"

  depends_on "bash"
  depends_on "bat"
  depends_on "fzf"
  depends_on "jq"

  def install
    libexec.install "bin", "lib"
    inreplace libexec/"bin/agentsemdee",
              "#!/usr/bin/env bash",
              "#!#{Formula["bash"].opt_bin}/bash"
    bin.write_env_script libexec/"bin/agentsemdee",
                         PATH: "#{Formula["bash"].opt_bin}:#{Formula["bat"].opt_bin}:#{Formula["fzf"].opt_bin}:#{Formula["jq"].opt_bin}:$PATH"
  end

  test do
    assert_match "agentsemdee #{version}", shell_output("#{bin}/agentsemdee --version")
    output = shell_output("#{bin}/agentsemdee --plain #{testpath}")
    assert_match "Managed", output
  end
end
