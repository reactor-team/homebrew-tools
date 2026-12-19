# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261219.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.2/reactor-cli_v1.20261219.2_darwin-arm64.tar.gz"
      sha256 "00d3ed666faa758fb507114a9d549eb6a66aad872389291269c2c2a346699aa9"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.2/reactor-cli_v1.20261219.2_darwin-amd64.tar.gz"
      sha256 "f7f0bc985a0616e71c26c7673c69fef72d80f2bd9ba7f551fc9f85d4c11ba84f"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.2/reactor-cli_v1.20261219.2_linux-arm64.tar.gz"
      sha256 "fc669ab29a5baea2cada79677d308fc303e3a35a17d19f075c2c873f55578b32"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.2/reactor-cli_v1.20261219.2_linux-amd64.tar.gz"
      sha256 "6d6a8f9878b83d840429a21aeb99b834a7e9b8b85ba42dd4f6b2a62b8fec9a7f"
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
