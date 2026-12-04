# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261204.14"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.14/reactor-cli_v1.20261204.14_darwin-arm64.tar.gz"
      sha256 "b910cf3d16542e219d8e78ed365e8f39c875a7a5abf042b84ca5735fefe1ed50"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.14/reactor-cli_v1.20261204.14_darwin-amd64.tar.gz"
      sha256 "381a0288b60edc34fd1265045fe47c36b51cf4dae7ec959c9549a5abec7ea6dc"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.14/reactor-cli_v1.20261204.14_linux-arm64.tar.gz"
      sha256 "262ba53ff39dcfd110e32ade9edbb0d2d5c1e8099983f75b98d2d7a1d17ff081"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.14/reactor-cli_v1.20261204.14_linux-amd64.tar.gz"
      sha256 "4f0ab7abdc9d94c55601dc4d9c6a6b5ea990990b820bd04aabb8556f69acc335"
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
