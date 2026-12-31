# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261231.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.2/reactor-cli_v1.20261231.2_darwin-arm64.tar.gz"
      sha256 "d6e9870d99977aa64f33ad5647d4cdd647c889c2868162d3f3a7f3a50b98cfff"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.2/reactor-cli_v1.20261231.2_darwin-amd64.tar.gz"
      sha256 "b82be3bf55040522af386b614334fde0225e7fc257e3d0a9bad448396b58623e"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.2/reactor-cli_v1.20261231.2_linux-arm64.tar.gz"
      sha256 "d4c56cdd85b36f58d92cd078315bb33351fbc6c2ebc395d427b553a597e07670"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.2/reactor-cli_v1.20261231.2_linux-amd64.tar.gz"
      sha256 "6eeb7b77f0298a015ef31e2b238e0449f5abac46c833dd9b162000e2d87a7537"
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
