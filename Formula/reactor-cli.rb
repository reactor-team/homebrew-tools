# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261222.24"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.24/reactor-cli_v1.20261222.24_darwin-arm64.tar.gz"
      sha256 "2e7329bd951f18b5a90a7a26b831c0d3306372a6cbe6d24d351d0f50644ab275"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.24/reactor-cli_v1.20261222.24_darwin-amd64.tar.gz"
      sha256 "a1144d43044ebcb683cfb1067a070f66585d0a699ddbce46056286bc66df58a9"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.24/reactor-cli_v1.20261222.24_linux-arm64.tar.gz"
      sha256 "290d3155883206bb1bf6caa90e35586995e2d3477aa66a8e0e7be10f92f50eed"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261222.24/reactor-cli_v1.20261222.24_linux-amd64.tar.gz"
      sha256 "186d3587cd980808bf487bf791b860fdeb4f1c7e23237d35e9ab4694196ed1da"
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
