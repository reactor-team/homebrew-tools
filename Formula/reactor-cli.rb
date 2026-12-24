# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261224.3"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.3/reactor-cli_v1.20261224.3_darwin-arm64.tar.gz"
      sha256 "f5fab96c4979df0912d95cb7d1cc8c210b8a03ba17d674698613cd9cfcccf87b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.3/reactor-cli_v1.20261224.3_darwin-amd64.tar.gz"
      sha256 "8b744a0445352b82b16452d3850c918db5985d4dd501615ac47bfed1ab88f34e"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.3/reactor-cli_v1.20261224.3_linux-arm64.tar.gz"
      sha256 "db6f98362b2ef4900de3fc577cd5dfbe10508c6a74d353f2ee331517c6bd0aeb"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.3/reactor-cli_v1.20261224.3_linux-amd64.tar.gz"
      sha256 "75ef796b4b4e2c371a720effd463fa26dd45be97a25178d2933d134df061cd48"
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
