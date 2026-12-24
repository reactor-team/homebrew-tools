# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261224.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.1/reactor-cli_v1.20261224.1_darwin-arm64.tar.gz"
      sha256 "6203438b75c8fdd77fb60937c665f0d2f03706a74ce8e8d1848e9ff2c0dae89c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.1/reactor-cli_v1.20261224.1_darwin-amd64.tar.gz"
      sha256 "48cf5ab50d6348b19c484851058b24d3f760841b721e39dd919d090fa0097a21"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.1/reactor-cli_v1.20261224.1_linux-arm64.tar.gz"
      sha256 "a0504b0749d8b615f82b8d107bfb2d69ec5eefb49a01502bdbbb00a16ca50538"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.1/reactor-cli_v1.20261224.1_linux-amd64.tar.gz"
      sha256 "ba9b3b61a1102db73581550e8ffb9b6dab962568d5dfa65a7a81f5cfe6f31f93"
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
