# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261223.25"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.25/reactor-cli_v1.20261223.25_darwin-arm64.tar.gz"
      sha256 "684313e3ae4c5fe5577bcb4889dc0986a56d14d1be8c0fd2763d8138940059b1"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.25/reactor-cli_v1.20261223.25_darwin-amd64.tar.gz"
      sha256 "6b41adb23d5f7eb6b452ea5679925702785efda05ae5fd3d13e706bba84353be"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.25/reactor-cli_v1.20261223.25_linux-arm64.tar.gz"
      sha256 "9fb36395c175bdcce2268ca50040b25e1955ee7391c1ea0e7b21d3cff0e7325b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.25/reactor-cli_v1.20261223.25_linux-amd64.tar.gz"
      sha256 "a872f4037a88824f54ea285513e36aba418f098872f060f55742016fbb021e7b"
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
