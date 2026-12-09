# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.43"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.43/reactor-cli_v1.20261208.43_darwin-arm64.tar.gz"
      sha256 "a39b9ce4e4f95e8b82604bb6b5aaf29b211a727f63bae110fc7d3574e77b5126"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.43/reactor-cli_v1.20261208.43_darwin-amd64.tar.gz"
      sha256 "8990879a6a5905b215756e41d1183278cc7f1098343aacd30fed6ab0c5ba1870"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.43/reactor-cli_v1.20261208.43_linux-arm64.tar.gz"
      sha256 "40a77df60d095e73ee0337dfa1703524d991adc7e843a9a1b1cf220d5602fef9"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.43/reactor-cli_v1.20261208.43_linux-amd64.tar.gz"
      sha256 "4f4ef6bb99587b2e7e60874845bb794e612c38ac3f5403ac6214c26b0c2396e3"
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
