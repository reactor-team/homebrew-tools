# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261223.23"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.23/reactor-cli_v1.20261223.23_darwin-arm64.tar.gz"
      sha256 "51dafd71697faa50608c1a38df7039bbf6c3e70f1f214a774b8304980ee32160"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.23/reactor-cli_v1.20261223.23_darwin-amd64.tar.gz"
      sha256 "2091379bb79816a7b3fb6572d9b00728e70a0ab148b71db14907e2ed58d00abf"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.23/reactor-cli_v1.20261223.23_linux-arm64.tar.gz"
      sha256 "701d4a37ff3785cb8bd9b023647222c016584086d9592a825e37d1f4192ec992"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.23/reactor-cli_v1.20261223.23_linux-amd64.tar.gz"
      sha256 "612f98947d8edd6c6351ef57bba51fe6c34436b8757dd97253f28795b095364e"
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
