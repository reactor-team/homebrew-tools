# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.2/reactor-cli_v1.20261215.2_darwin-arm64.tar.gz"
      sha256 "ba8b4d06f9f7cdac8701dd6f1a1730653228255521bb4b260c128a41ce41d5b6"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.2/reactor-cli_v1.20261215.2_darwin-amd64.tar.gz"
      sha256 "6051aaf167d54f90cd46ec028022f255d172fba57f4646e166ec9e5e326f9e11"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.2/reactor-cli_v1.20261215.2_linux-arm64.tar.gz"
      sha256 "a3130d1ff98b4973d2a477ddbed8694baeaeb3dc57869895910e95514fe1ea28"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.2/reactor-cli_v1.20261215.2_linux-amd64.tar.gz"
      sha256 "ca6e5b52b9142cb67322d0ed3345569d48b7d6f60ebbe46eb095c2bf3f022981"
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
