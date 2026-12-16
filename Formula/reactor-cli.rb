# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261216.21"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.21/reactor-cli_v1.20261216.21_darwin-arm64.tar.gz"
      sha256 "099b320b6d6fd145ab727b00e828a9ff4d3fad8448ad57e68e1d5e47817407fb"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.21/reactor-cli_v1.20261216.21_darwin-amd64.tar.gz"
      sha256 "0248e629146543676eefa6588358f5476ae78722aae80882af3c05fd5ed1bc13"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.21/reactor-cli_v1.20261216.21_linux-arm64.tar.gz"
      sha256 "ae3a4b91d600d19729c0207e85db107b0a2649f42a787c8337e203614a67d385"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.21/reactor-cli_v1.20261216.21_linux-amd64.tar.gz"
      sha256 "98f03652e448522d2497bedc72dff489aec88a1e17c13c897199b2ed8660453a"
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
