# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261201.13"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.13/reactor-cli_v1.20261201.13_darwin-arm64.tar.gz"
      sha256 "200d43be026e847701121d13a3e05ec849a3194f9861a3c7ad33ac65060301b1"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.13/reactor-cli_v1.20261201.13_darwin-amd64.tar.gz"
      sha256 "349ae5b874e1be7f23f9c94fec95379c12b0cb45739e7eb6b7e35242d952b84f"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.13/reactor-cli_v1.20261201.13_linux-arm64.tar.gz"
      sha256 "119500c9424811255a7cab57f15c2715eebbf5b32c0416a39bea6ac0984a6e20"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.13/reactor-cli_v1.20261201.13_linux-amd64.tar.gz"
      sha256 "7412116f602bb22c2e5877add8e26da14e8bebfe34801865bbca2e816ecd58f8"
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
