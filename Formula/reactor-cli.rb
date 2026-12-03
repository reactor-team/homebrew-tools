# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261203.17"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.17/reactor-cli_v1.20261203.17_darwin-arm64.tar.gz"
      sha256 "cbc3e16352c286eae86dc06b538ce3e15948c6a53ad9d8bed74603a140bd7023"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.17/reactor-cli_v1.20261203.17_darwin-amd64.tar.gz"
      sha256 "d50a95a6dcd4189b4693acac7b79ffa05daa673ff09096ed213fe8124f905c13"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.17/reactor-cli_v1.20261203.17_linux-arm64.tar.gz"
      sha256 "aeba218e39a641a970c25d4d2e34cdc1e83b3f5f0db748389cde404853acc248"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.17/reactor-cli_v1.20261203.17_linux-amd64.tar.gz"
      sha256 "0828aa86007142874fdc2b34a6f083bd65ad49cc5ae9aca1afd903449e846e6a"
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
