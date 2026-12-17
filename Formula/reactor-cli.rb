# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261217.3"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261217.3/reactor-cli_v1.20261217.3_darwin-arm64.tar.gz"
      sha256 "ce55dc1eefd21d58500ccbb7db396df3c8cfa3f07c5eff1517ab823fb1be38dc"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261217.3/reactor-cli_v1.20261217.3_darwin-amd64.tar.gz"
      sha256 "56113f2f77b2822661643f0d1fee17ae0d144af678561c2bf16f85c031966384"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261217.3/reactor-cli_v1.20261217.3_linux-arm64.tar.gz"
      sha256 "9eb1ad9193f6fa0d95ae8fc55449b1a7291b6dadc9faf44ff8cac0b2cdfe192b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261217.3/reactor-cli_v1.20261217.3_linux-amd64.tar.gz"
      sha256 "24b998da1c0253df396ed9e150582fabb0958bc02207a9972a13ad0144841cf8"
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
