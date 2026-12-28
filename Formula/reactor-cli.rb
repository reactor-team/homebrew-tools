# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261228.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261228.4/reactor-cli_v1.20261228.4_darwin-arm64.tar.gz"
      sha256 "203b7a15dc9eb32d5f08d47e1b53c04a59efbbb2a1590297010c96fe917cfe55"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261228.4/reactor-cli_v1.20261228.4_darwin-amd64.tar.gz"
      sha256 "1efd9d6044532221219e28a3eaee275d9218c501358365a726e326549f6d95b2"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261228.4/reactor-cli_v1.20261228.4_linux-arm64.tar.gz"
      sha256 "e581c6aa38183b38a92d29d73218889826d3dae5f51e37a70eebdd04e7f368f8"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261228.4/reactor-cli_v1.20261228.4_linux-amd64.tar.gz"
      sha256 "b27f7195f518f138c9f7d95431f45cda1d25262e1bf5b02e4b448c9312d4944a"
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
