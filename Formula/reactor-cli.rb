# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261207.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261207.4/reactor-cli_v1.20261207.4_darwin-arm64.tar.gz"
      sha256 "7b471043483b05686a358dd68c5dcfc35bc188a622b29b96dc6aecb0c8032671"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261207.4/reactor-cli_v1.20261207.4_darwin-amd64.tar.gz"
      sha256 "020b1a45c1b7c8736ef9e12046e45b716b5949d50b4d6975d86909188989c0ad"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261207.4/reactor-cli_v1.20261207.4_linux-arm64.tar.gz"
      sha256 "cb983a6f134c26f519800f7498422ae9ce9da285a51fd33ea3d667792370e822"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261207.4/reactor-cli_v1.20261207.4_linux-amd64.tar.gz"
      sha256 "27c5c1f31456f72105a7c09b2d38ef58483fc065909a14dc32a64e4d01896319"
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
