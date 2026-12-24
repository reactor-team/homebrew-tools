# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261224.18"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.18/reactor-cli_v1.20261224.18_darwin-arm64.tar.gz"
      sha256 "39b667d3c1cecf53fb568d710de3eb065e1d34d9796825d51c5f355b9b914ad6"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.18/reactor-cli_v1.20261224.18_darwin-amd64.tar.gz"
      sha256 "3608ef3bcb42b90b51fda8aa0d10bbfdd48c3ed7c6d7757b2687821a28d06405"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.18/reactor-cli_v1.20261224.18_linux-arm64.tar.gz"
      sha256 "91aa44004061566ec9154c01eadf03d0414ad8808e41c7358fa9b03456201f43"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.18/reactor-cli_v1.20261224.18_linux-amd64.tar.gz"
      sha256 "43c7edbfee1ef6de83a7dfd1a4e2e6c0658b9cb73bae1255ae9fbe4b8275eb02"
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
