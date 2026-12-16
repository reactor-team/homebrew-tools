# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261216.16"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.16/reactor-cli_v1.20261216.16_darwin-arm64.tar.gz"
      sha256 "3a2c6b2337b1b5f1cd269e015b4e427725e381a4f9526ce0190ced3c75dabc16"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.16/reactor-cli_v1.20261216.16_darwin-amd64.tar.gz"
      sha256 "ad79b7e6569244ec6b70486cc3f122077eab9226fe82fd711570f36ee2382bb4"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.16/reactor-cli_v1.20261216.16_linux-arm64.tar.gz"
      sha256 "35bda67380591ca97c5634aeaa7e3d760e795ca5613e6f383a2acaff1e95ef77"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.16/reactor-cli_v1.20261216.16_linux-amd64.tar.gz"
      sha256 "6c6ce1c6bd2641837fd5df8a27e5b01661cecd3923a7ae9be16fc2ab0d35346b"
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
