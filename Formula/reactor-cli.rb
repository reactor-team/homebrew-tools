# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261218.9"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261218.9/reactor-cli_v1.20261218.9_darwin-arm64.tar.gz"
      sha256 "c7cf5b6e959317faf3e23253111d69df1f2a75eb57e67d26a17b9e4240df589e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261218.9/reactor-cli_v1.20261218.9_darwin-amd64.tar.gz"
      sha256 "2632bf570c709e094c40d53138fd6e804be5b2fc8a6f4c38ab858cd15e5acc72"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261218.9/reactor-cli_v1.20261218.9_linux-arm64.tar.gz"
      sha256 "f1da6c692bac4e9c75747c7b94012da0c3c6e44da961e7602283c21961dc15bd"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261218.9/reactor-cli_v1.20261218.9_linux-amd64.tar.gz"
      sha256 "e63d8bfa2d5c6643952640019559e055d78d783af85a2559a411f0e387fb3d36"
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
