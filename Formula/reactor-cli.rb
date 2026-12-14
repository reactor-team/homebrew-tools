# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261214.10"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.10/reactor-cli_v1.20261214.10_darwin-arm64.tar.gz"
      sha256 "7446bc80408eb4be54d91f17927da1e132b5cffe5605f9219300bbbd93359dc4"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.10/reactor-cli_v1.20261214.10_darwin-amd64.tar.gz"
      sha256 "3ab0756b75eee3607d8a774fa74a47b366691ade8f033b2d8a177bd4bfa1eca7"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.10/reactor-cli_v1.20261214.10_linux-arm64.tar.gz"
      sha256 "180310d52781cc721c774238a4188fd738cbd5400336db45edf530c32db0316c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.10/reactor-cli_v1.20261214.10_linux-amd64.tar.gz"
      sha256 "2732b4a6515f02d5181fcc1570fbcab9fc8cd5c65f5f621efd3c1bb94a287f3b"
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
