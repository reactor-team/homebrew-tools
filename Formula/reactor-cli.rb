# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261203.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.2/reactor-cli_v1.20261203.2_darwin-arm64.tar.gz"
      sha256 "24a126b23cc830b323c1506c96645d8f4ad56d73219caa37b7ece7bee3594c95"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.2/reactor-cli_v1.20261203.2_darwin-amd64.tar.gz"
      sha256 "8039e4a6c868b73580324892ca736bac062980fbb8d877af72d716845a25a761"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.2/reactor-cli_v1.20261203.2_linux-arm64.tar.gz"
      sha256 "f1512445320c56436885df4176e7fb2793ae78394c98418556a2b75552616569"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.2/reactor-cli_v1.20261203.2_linux-amd64.tar.gz"
      sha256 "1653a5cf78699dc64a1a5c5ecc788a0e81ecf57b1aa13c901af933d858f54fea"
    end
  end

  def install
    bin.install "reactor"
    # `reactor upgrade` reads this file and prints the command instead of
    # replacing a binary that Homebrew owns.
    (lib/"reactor-cli/upgrade-command").write "brew upgrade reactor-team/tools/reactor-cli\n"
  end

  test do
    output = shell_output("#{bin}/reactor version 2>&1")
    assert_match version.to_s, output
    assert_equal "brew upgrade reactor-team/tools/reactor-cli\n",
                 (lib/"reactor-cli/upgrade-command").read
  end
end
