# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261214.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.1/reactor-cli_v1.20261214.1_darwin-arm64.tar.gz"
      sha256 "1aab1f359a9c8d5c2b62bf318035e5d51a5d84fcd4af1c3f1fbff2fff0042549"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.1/reactor-cli_v1.20261214.1_darwin-amd64.tar.gz"
      sha256 "5bbb9e2194d86de9a7a1ce17b08622ea6ee7c672f8856054b6938ab6a6be8489"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.1/reactor-cli_v1.20261214.1_linux-arm64.tar.gz"
      sha256 "413bfe078c057d91145c808f213fc62ff90f2778483fd5b1e8aa21f213f9755a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.1/reactor-cli_v1.20261214.1_linux-amd64.tar.gz"
      sha256 "5f8a989f902b8ed92eb970410976f83cae0b17f57c8ca1b6c1b3119e9b99c751"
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
