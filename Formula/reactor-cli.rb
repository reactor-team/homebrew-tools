# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261202.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.2/reactor-cli_v1.20261202.2_darwin-arm64.tar.gz"
      sha256 "9cb5f4a0b036a9422a51102e48270358ab5e788d3100900b048c13a6f566d02a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.2/reactor-cli_v1.20261202.2_darwin-amd64.tar.gz"
      sha256 "56b0d52e77e55eda7896869a28267db5c211e84152737c6dc5e864e09671f139"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.2/reactor-cli_v1.20261202.2_linux-arm64.tar.gz"
      sha256 "473c96aa7509dc0239d9c194afdab418239a7293102c2a8a3bee3e0b65440f0e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.2/reactor-cli_v1.20261202.2_linux-amd64.tar.gz"
      sha256 "8cb6a6d46813321ac9e3227b1b8b368314847c443799a88638ce13cbb43275fd"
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
