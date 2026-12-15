# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.8"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.8/reactor-cli_v1.20261215.8_darwin-arm64.tar.gz"
      sha256 "3a3a2e828d61fb99c4a70b19bfe1d37e08c3d6743b1753d8d388912e32caa11c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.8/reactor-cli_v1.20261215.8_darwin-amd64.tar.gz"
      sha256 "94134e0951899497e636d36339f608c8f954e69f4cbe8924810e185ffd8f3fd6"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.8/reactor-cli_v1.20261215.8_linux-arm64.tar.gz"
      sha256 "9100bf22c611358a52be714e11a31ed4c92345d11db08027d899ec9422c10c54"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.8/reactor-cli_v1.20261215.8_linux-amd64.tar.gz"
      sha256 "e50a82b476f9ca298076489ace49014122312e6f51cdffa277d6343c9b6579b0"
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
