# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261222.25"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.25/reactor-cli_v1.20261222.25_darwin-arm64.tar.gz"
      sha256 "232d566d2cc5a23f5d1109cabf95c0366d9858d2b6e39001d552cb8b0d511fc6"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.25/reactor-cli_v1.20261222.25_darwin-amd64.tar.gz"
      sha256 "25b2b1127b082210c85e7ed8f265fa46de89601b11bcd6e91d01c37df8ca22f6"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.25/reactor-cli_v1.20261222.25_linux-arm64.tar.gz"
      sha256 "568d47a5afddbd64c68abe62063a31aac529d8aced2854406156c15265aaa063"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.25/reactor-cli_v1.20261222.25_linux-amd64.tar.gz"
      sha256 "aaadfaf687a62622745eba6e4445e6de60dba2abb523a2d15c6b5613e27159a3"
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
