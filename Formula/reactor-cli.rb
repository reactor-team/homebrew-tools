# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261216.11"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.11/reactor-cli_v1.20261216.11_darwin-arm64.tar.gz"
      sha256 "df699138e42842b0209c250b9f57335f724aebeeee260cd4f7c84000ad024086"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.11/reactor-cli_v1.20261216.11_darwin-amd64.tar.gz"
      sha256 "29ef3737cdfd8f20803694fde4037d5ce11082bcc86a32039f74fff918a4db4c"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.11/reactor-cli_v1.20261216.11_linux-arm64.tar.gz"
      sha256 "2c7dbb311ece655aa0bfce7670b750d39dde03bb5d5d6f65bb3a1467d80b4ec7"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.11/reactor-cli_v1.20261216.11_linux-amd64.tar.gz"
      sha256 "9d4b5e5ac9af816bbe410a966a0639970b07b565886c9398e527bd6e33084a08"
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
