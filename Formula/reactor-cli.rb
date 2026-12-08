# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.26"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.26/reactor-cli_v1.20261208.26_darwin-arm64.tar.gz"
      sha256 "5437f13beb19954b452e41b36b655ea842413e0260df1173706ecc51e88943ec"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.26/reactor-cli_v1.20261208.26_darwin-amd64.tar.gz"
      sha256 "b92d91cb9a788f70d1053a73598420038ea7da2421cce7e9f6c0a112bfb0b26f"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.26/reactor-cli_v1.20261208.26_linux-arm64.tar.gz"
      sha256 "9d59fd5bcce3dc488cca5494f4f7af989c9e6abd9e5471e31bba0bd8b2c60bf6"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.26/reactor-cli_v1.20261208.26_linux-amd64.tar.gz"
      sha256 "9e00f975e90cec4ca010cd1fda47f9642f04d7a81c24e48282533da4d8ef7b0f"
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
