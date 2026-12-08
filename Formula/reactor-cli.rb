# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.27"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.27/reactor-cli_v1.20261208.27_darwin-arm64.tar.gz"
      sha256 "3a2061ca083d5a69f44d95e07a3131167069d875d23553c0342231d6ddda512a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.27/reactor-cli_v1.20261208.27_darwin-amd64.tar.gz"
      sha256 "eb6d22177a0643e4f2054803f577f838e6913f5afbe546d0414e600ef2a84d15"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.27/reactor-cli_v1.20261208.27_linux-arm64.tar.gz"
      sha256 "b7435293f6e7f20d8d387daa73e792f93c80d970ebb663a4708c85154a4772f6"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.27/reactor-cli_v1.20261208.27_linux-amd64.tar.gz"
      sha256 "3c22321da0e1c4563baa2c95db4204d4db359f68671dc6b3ecdf33fd6d7b5676"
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
