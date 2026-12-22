# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261222.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.1/reactor-cli_v1.20261222.1_darwin-arm64.tar.gz"
      sha256 "9732273917115eef3ef86b9191fd8820f137d83ad474e4e7519b37489212d3ea"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.1/reactor-cli_v1.20261222.1_darwin-amd64.tar.gz"
      sha256 "49516587b66e280f6ab8282c63c412e63cf48f0e67a78eff86ae4724613bc951"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.1/reactor-cli_v1.20261222.1_linux-arm64.tar.gz"
      sha256 "feb1a6ea24d73ae0d04a3c4b84a20f4db82ca042c244245392b623b18b2fc7cc"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.1/reactor-cli_v1.20261222.1_linux-amd64.tar.gz"
      sha256 "64d35de5e84e78a7a0627f659a1b1862524cf346e1c2cc25e524bcfd60fd5acd"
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
