# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261209.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.4/reactor-cli_v1.20261209.4_darwin-arm64.tar.gz"
      sha256 "4ca22ee5140fa4d12c5aa7a86f0f52824f567b4d2c30115193ccab94f37d0f18"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.4/reactor-cli_v1.20261209.4_darwin-amd64.tar.gz"
      sha256 "db002392a46cbc8bb50140464415bb8f69c919b858bb662a781c4291bf831ec3"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.4/reactor-cli_v1.20261209.4_linux-arm64.tar.gz"
      sha256 "c068d219a54f71a2c60817276c13c6470826127fdfbc276175784b0a96bf39b4"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.4/reactor-cli_v1.20261209.4_linux-amd64.tar.gz"
      sha256 "0fba6d8aa2e0aa38709f8ae806819f10d229dcfb5a6887174a8814db53f99492"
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
