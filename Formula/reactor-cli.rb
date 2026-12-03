# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261203.20"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.20/reactor-cli_v1.20261203.20_darwin-arm64.tar.gz"
      sha256 "5db67c83b8291a6329c3d191d369b1452ae95c0b10b221ea6a43176ff75a598b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.20/reactor-cli_v1.20261203.20_darwin-amd64.tar.gz"
      sha256 "cd9d9c141f571496e3752bde8c23a56b9d1e358df55d3f66bcb7e218d9cbe8ee"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.20/reactor-cli_v1.20261203.20_linux-arm64.tar.gz"
      sha256 "b04d6330a73f7e5dd5f83377c2a3397c0f71ecb4e922b88233d171cd19a07148"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.20/reactor-cli_v1.20261203.20_linux-amd64.tar.gz"
      sha256 "f54fef3dfb33627907f500013ffacbd4aed8317b5e7b1fffdf1a1527aca62d96"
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
