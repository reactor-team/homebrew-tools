# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261201.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.1/reactor-cli_v1.20261201.1_darwin-arm64.tar.gz"
      sha256 "2ccee6831604445d0ee6ff59ab763a75ee0208ed8d846247359401c3e4cdd78c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.1/reactor-cli_v1.20261201.1_darwin-amd64.tar.gz"
      sha256 "010747f40951dba15154d73ad40c5ef1301b57a2f51dfa7465f0d94570788528"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.1/reactor-cli_v1.20261201.1_linux-arm64.tar.gz"
      sha256 "7467816454e711965a4f7ae2bd9ea5b336a420d15be7e109228ebc5ff18a2be6"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.1/reactor-cli_v1.20261201.1_linux-amd64.tar.gz"
      sha256 "fabe919fb5fccbbe78505ef522122714df073b12591524f5c0b225dc57bb690e"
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
