# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261213.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261213.2/reactor-cli_v1.20261213.2_darwin-arm64.tar.gz"
      sha256 "30618600f6560a6d854024120e9128a34bb8f5282b851565e88757e46fbd9d6f"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261213.2/reactor-cli_v1.20261213.2_darwin-amd64.tar.gz"
      sha256 "a56699d3a2ff7225dfc8963686415732f8e8a1801e8a194d98075c7620d9fc5e"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261213.2/reactor-cli_v1.20261213.2_linux-arm64.tar.gz"
      sha256 "767f4616820f0a478219f5f737be69969214bc189939c5402a6d52f4c10a6966"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261213.2/reactor-cli_v1.20261213.2_linux-amd64.tar.gz"
      sha256 "acd30c7593c30db46f9fcefebe5df13ce41a8b2d4ae5739dbf6fbd411b2a0c32"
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
