# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.15"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.15/reactor-cli_v1.20261211.15_darwin-arm64.tar.gz"
      sha256 "25daac9b85919f5f8b0ab9a40b607aba35a38cd4d0025479f300ce9c6e6f721e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.15/reactor-cli_v1.20261211.15_darwin-amd64.tar.gz"
      sha256 "205a9b608708f888a01a1a4f1e462a7ce0891286f6a2031039c0b9682c494940"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.15/reactor-cli_v1.20261211.15_linux-arm64.tar.gz"
      sha256 "b51c234bb520737a5b1b85e03c926eabb5846bf448567fa2a13db46e15d87469"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.15/reactor-cli_v1.20261211.15_linux-amd64.tar.gz"
      sha256 "f5d80f5921a81a32538b625fd08c6bdadc439b97083fd69eb642a1fd5a06bc66"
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
