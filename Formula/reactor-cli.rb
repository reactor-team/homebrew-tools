# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261202.14"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.14/reactor-cli_v1.20261202.14_darwin-arm64.tar.gz"
      sha256 "6f3c413b2621eb2cc565e91e13f60543a8161bdc570a99f3540af7d8000db3ab"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.14/reactor-cli_v1.20261202.14_darwin-amd64.tar.gz"
      sha256 "b6ecaa474a5eb34cef41d6eab611cad366ff4937eb39745e3113899c4c5a7d84"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.14/reactor-cli_v1.20261202.14_linux-arm64.tar.gz"
      sha256 "6d7637c87c3962adc6de25147e697911a044783793047e16cfde0c7cb67652d9"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.14/reactor-cli_v1.20261202.14_linux-amd64.tar.gz"
      sha256 "2491f6e44ceb9e153e6b93b18e15d39b1b8f121635f69507e06948f6dfb2424d"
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
