# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261203.21"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.21/reactor-cli_v1.20261203.21_darwin-arm64.tar.gz"
      sha256 "fb764868a48307f4b1e060555b8ec2892548811b672c3ef9260c8172aa051870"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.21/reactor-cli_v1.20261203.21_darwin-amd64.tar.gz"
      sha256 "c8e5ece349cc13254d443c7ccd91cf82d4d36db03335bd01485ed2407eba663c"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.21/reactor-cli_v1.20261203.21_linux-arm64.tar.gz"
      sha256 "6043224e12a08b40d92a36e9ad69de344349d5a68073fa9641b83a6bbf629713"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.21/reactor-cli_v1.20261203.21_linux-amd64.tar.gz"
      sha256 "7ebd9c15c6019d4168eb3b496f65656cd44ee29d91f0d3237d83115720271775"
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
