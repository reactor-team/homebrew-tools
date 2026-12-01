# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261201.20"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.20/reactor-cli_v1.20261201.20_darwin-arm64.tar.gz"
      sha256 "e34512c66ec5da87061bbac57be941158a9f3d99d1e3368daa27b0e0c05d1fc6"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.20/reactor-cli_v1.20261201.20_darwin-amd64.tar.gz"
      sha256 "6636f2da3e91fa5d240c55618fadbbf7f37c64fd994b4fcc8222d6ee12b3821f"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.20/reactor-cli_v1.20261201.20_linux-arm64.tar.gz"
      sha256 "7a496fcaf018eb8c185d180e939628b7577e962eac432b2b244fddec83a3db29"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.20/reactor-cli_v1.20261201.20_linux-amd64.tar.gz"
      sha256 "23a6d2c8c65d953e75560b48fffadd5e4b9336849de0a8837ac9484fbc179798"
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
