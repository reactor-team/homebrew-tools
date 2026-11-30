# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261130.15"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.15/reactor-cli_v1.20261130.15_darwin-arm64.tar.gz"
      sha256 "613c9675e886a56b547c9d28ed00d3e5b199ed3e0614d0cbc18b8360cfe1969f"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.15/reactor-cli_v1.20261130.15_darwin-amd64.tar.gz"
      sha256 "bdec98f16414b9903f535fedc99aff81a8f6dea766edccab2d234fa4ec2b10ce"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.15/reactor-cli_v1.20261130.15_linux-arm64.tar.gz"
      sha256 "c6369701911d00ba5515765a0cd5cbc753849cf2f2e78430a4ad5dd62130e9a1"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.15/reactor-cli_v1.20261130.15_linux-amd64.tar.gz"
      sha256 "544ba3beae610cdf605092b1eab7344af401217a48d92328d6078da6f791ea16"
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
