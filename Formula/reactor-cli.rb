# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.19"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.19/reactor-cli_v1.20261208.19_darwin-arm64.tar.gz"
      sha256 "a11bd0ccca0d032d0de489fd178ab9deb111342b19a57d35bbc88617e41e248f"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.19/reactor-cli_v1.20261208.19_darwin-amd64.tar.gz"
      sha256 "b94e697ce065347ca614f1dc1102a2f6005bb2d317800275102c086bb142b2cc"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.19/reactor-cli_v1.20261208.19_linux-arm64.tar.gz"
      sha256 "bd48bf7044333008cd70ac73e30c73f9548aa3032dfdf2e998ba0ce894a711a1"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.19/reactor-cli_v1.20261208.19_linux-amd64.tar.gz"
      sha256 "dcf5dfb3ca02f9018c33cdcf77640c16940fcb46c920426e167ecb05efe4f59c"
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
