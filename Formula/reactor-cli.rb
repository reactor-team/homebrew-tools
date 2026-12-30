# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261230.12"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.12/reactor-cli_v1.20261230.12_darwin-arm64.tar.gz"
      sha256 "5c104275dffdcdf1d74a9162056858cf9406d21b6e39e96ece20b3ca57201ca0"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.12/reactor-cli_v1.20261230.12_darwin-amd64.tar.gz"
      sha256 "e28cb602614a0f6aa6ad97c18dda5b7cd8b78c064ab13b28bbe9c5b22dff8091"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.12/reactor-cli_v1.20261230.12_linux-arm64.tar.gz"
      sha256 "4be1806d34e40175c8b40ea01037ebe1d213b7da5b4b98a6ecd83ee2fe092b06"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.12/reactor-cli_v1.20261230.12_linux-amd64.tar.gz"
      sha256 "b72d74f7ce7f47a2e4948c263cdd1d90b16dca0d939327b2572b30fc5de38281"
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
