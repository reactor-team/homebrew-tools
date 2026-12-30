# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261230.20"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.20/reactor-cli_v1.20261230.20_darwin-arm64.tar.gz"
      sha256 "8d312c36e6cd6d6b6449482263376c897a5c2f1e649d1670a6fcd0d673464729"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.20/reactor-cli_v1.20261230.20_darwin-amd64.tar.gz"
      sha256 "af12fc894d9e5e6551f54a63af8b9704e019cd5b4381ee78a95d995612d9886c"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.20/reactor-cli_v1.20261230.20_linux-arm64.tar.gz"
      sha256 "466c12f548ea1a25b9015cc56c454d95080c0d0972d38192f95647de28faaa6f"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.20/reactor-cli_v1.20261230.20_linux-amd64.tar.gz"
      sha256 "b5953c00daf9c03b866e29f62993a1b01ea04b0f3fbc661ecc705c02f38290e0"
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
