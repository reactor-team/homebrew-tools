# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261223.26"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.26/reactor-cli_v1.20261223.26_darwin-arm64.tar.gz"
      sha256 "91064608c1957368cb75978b9fdd7a7014ab67fcc89d232f14742d33e318d6bf"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.26/reactor-cli_v1.20261223.26_darwin-amd64.tar.gz"
      sha256 "a7d7961b25fc53a9ee40fa94ecb2036c775c6e4f66e4eb090e4beb9783f6f62a"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.26/reactor-cli_v1.20261223.26_linux-arm64.tar.gz"
      sha256 "f26c2a06944786652844f6b5670b5993b287f08c25a9e5c809f0ab0dd54eeffe"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.26/reactor-cli_v1.20261223.26_linux-amd64.tar.gz"
      sha256 "59eeae0cf71f438565ee200a8c581463dc2075aa1fb85d99f8d8c9bba887a99d"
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
