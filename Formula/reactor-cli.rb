# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.29"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.29/reactor-cli_v1.20261211.29_darwin-arm64.tar.gz"
      sha256 "9dc1441327337d038a13f21f0d83fa4abc56941d5ad7389901786f441b11cd7e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.29/reactor-cli_v1.20261211.29_darwin-amd64.tar.gz"
      sha256 "a86576eb45d51b503dff1f08df5050a4cfed45400abd34f7459a1e724b6212a2"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.29/reactor-cli_v1.20261211.29_linux-arm64.tar.gz"
      sha256 "4fff9f80506068c8169b23a6c8ea0fba271fe992a4d93e1fe8e5797e6cae96cc"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.29/reactor-cli_v1.20261211.29_linux-amd64.tar.gz"
      sha256 "fe016df0711a872273db05d89668bc76e19507ad6656a7ae453ee7bea6ed3192"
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
