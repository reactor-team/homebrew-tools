# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261219.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.4/reactor-cli_v1.20261219.4_darwin-arm64.tar.gz"
      sha256 "80d5b88634b65c822d9f707d74b7e96c8571d1d8fe4713b5e58965ca5d7f129e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.4/reactor-cli_v1.20261219.4_darwin-amd64.tar.gz"
      sha256 "24ef4594415fb55aaf9d595fcb00f423af8ab07403e69119b208f3cc5398d971"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.4/reactor-cli_v1.20261219.4_linux-arm64.tar.gz"
      sha256 "f2a9de5795df0e275670ffca1d5c48550ad91ef7e237d67c5a55a4c286c8e033"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.4/reactor-cli_v1.20261219.4_linux-amd64.tar.gz"
      sha256 "bf3787696d337ce538a8f356f06e4363e8fd996563e469456765e42877f42fbd"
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
