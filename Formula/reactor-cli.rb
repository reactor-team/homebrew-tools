# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.28"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.28/reactor-cli_v1.20261208.28_darwin-arm64.tar.gz"
      sha256 "d730aabfaff5a77fa1c09ee6049964154c0ee8f78d597090efc3a818aa34ac70"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.28/reactor-cli_v1.20261208.28_darwin-amd64.tar.gz"
      sha256 "a8e0bc8c8c29a7ca7165b74e23bdf7abc8a4f1cb624e91966efaa06d93896583"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.28/reactor-cli_v1.20261208.28_linux-arm64.tar.gz"
      sha256 "316a22b7524bac16ac229dd3ca6c6e2f8d49d0982817d777f4db63f65a00a0c7"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.28/reactor-cli_v1.20261208.28_linux-amd64.tar.gz"
      sha256 "4d3fd3f9f4b2c73532573981c65afd1e9cda0168300983101df24de387cb76fa"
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
