# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261224.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.2/reactor-cli_v1.20261224.2_darwin-arm64.tar.gz"
      sha256 "2b0ff0c67ef46989675e87bbfcf03e69d095358079c8b2ee2b003d39ed5406a4"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.2/reactor-cli_v1.20261224.2_darwin-amd64.tar.gz"
      sha256 "a38f6ebd3fb62ddfd4f3887487db11d2e46e3fd4fe814281766488a5b1c857d5"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.2/reactor-cli_v1.20261224.2_linux-arm64.tar.gz"
      sha256 "2f3727fdfd35e755d8d0d4cda3d8e2535fbb7f3ccb1fcf05b48f19e86c1d9b50"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.2/reactor-cli_v1.20261224.2_linux-amd64.tar.gz"
      sha256 "839c75c49ae1e601f08574303ca08966903471df854e3876991b4463e00bff06"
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
