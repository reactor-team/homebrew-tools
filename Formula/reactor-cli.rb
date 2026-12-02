# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261202.5"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.5/reactor-cli_v1.20261202.5_darwin-arm64.tar.gz"
      sha256 "fcc2d1975891f325dedd1157ee6418dee29df42d210498048bdb1a82cec1a239"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.5/reactor-cli_v1.20261202.5_darwin-amd64.tar.gz"
      sha256 "3f594389c17ba8780dd1c3608f912bb27abbd610dc5b751125d4a957f550ea0d"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.5/reactor-cli_v1.20261202.5_linux-arm64.tar.gz"
      sha256 "fa0e907799f3adbd7018f4c8ec8045a450b92d43a9117d3438ad409f312be16e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.5/reactor-cli_v1.20261202.5_linux-amd64.tar.gz"
      sha256 "71035c4123bc012b49950923c02002f6217d18b03db085fa2a53a29097f0a2b1"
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
