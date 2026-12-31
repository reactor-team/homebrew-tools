# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261231.16"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.16/reactor-cli_v1.20261231.16_darwin-arm64.tar.gz"
      sha256 "ee79d3993422130a15fbca0a6d6af62924221e979ddc6deb4acf07de6edee91b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.16/reactor-cli_v1.20261231.16_darwin-amd64.tar.gz"
      sha256 "1d70ab0371aea8c72a5e5602745764953cb4c32a916e8d5a71df78aa5544f514"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.16/reactor-cli_v1.20261231.16_linux-arm64.tar.gz"
      sha256 "69b8ddfd8a5434ac2738d1576a6deb4f0b82a157ccb2fb4555cea4ddbf7b6be8"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.16/reactor-cli_v1.20261231.16_linux-amd64.tar.gz"
      sha256 "b48608833788cdb189d99a90bc183dc9c690c759e90e114a5dcde5f4f42c9ef7"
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
