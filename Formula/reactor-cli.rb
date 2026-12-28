# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261228.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261228.2/reactor-cli_v1.20261228.2_darwin-arm64.tar.gz"
      sha256 "2117bf2c1742f5a45098e568f93f762157c4f341450d7f0ac25a04542c051474"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261228.2/reactor-cli_v1.20261228.2_darwin-amd64.tar.gz"
      sha256 "ade530d40f054bd47f6880394b6356aae43719581a2440acb67f3b739c16b3e0"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261228.2/reactor-cli_v1.20261228.2_linux-arm64.tar.gz"
      sha256 "72787de44dab09a08f5f109d71881125f841129d3dc7ad3c63784877f6108227"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261228.2/reactor-cli_v1.20261228.2_linux-amd64.tar.gz"
      sha256 "a519252297c832f149a5063e14863cda0b00c388f273ad347898f3d025e82aa9"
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
