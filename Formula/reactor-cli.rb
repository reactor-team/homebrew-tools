# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.7"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.7/reactor-cli_v1.20261208.7_darwin-arm64.tar.gz"
      sha256 "de99848447a261d9cafc6b894a5be52a1eaa2f217ce23a5aa438915522d2e438"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.7/reactor-cli_v1.20261208.7_darwin-amd64.tar.gz"
      sha256 "0ed8f50f8bb3b02854028cad23f270c6aa0b1885a4913a86275d430e20795a2e"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.7/reactor-cli_v1.20261208.7_linux-arm64.tar.gz"
      sha256 "16414e2a138783beb7b81ef2382ebc73f033ffc5ceda25ecdd02331c405a0627"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.7/reactor-cli_v1.20261208.7_linux-amd64.tar.gz"
      sha256 "d084940ed45ba0100996fe81d2cb3934d542561a7608aec5579b0b74b70d00e8"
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
