# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261223.19"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.19/reactor-cli_v1.20261223.19_darwin-arm64.tar.gz"
      sha256 "f4e8575701743124abb38da560b491cb504cf614892923732d2f35e8ec6a6a15"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.19/reactor-cli_v1.20261223.19_darwin-amd64.tar.gz"
      sha256 "f22a70d6f87e88b751f5cbf9b14c7db208f389ccf8ac53b8f2063b07c45d565a"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.19/reactor-cli_v1.20261223.19_linux-arm64.tar.gz"
      sha256 "87860f272435e93195f01133008a286497df85ef17a7b85864d4f78d27800f45"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.19/reactor-cli_v1.20261223.19_linux-amd64.tar.gz"
      sha256 "aa646c00e3b3e50a3628036ab8e7197f8308d882c9861b00336d836d9498df3d"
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
