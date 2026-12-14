# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261214.5"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.5/reactor-cli_v1.20261214.5_darwin-arm64.tar.gz"
      sha256 "ed1c703028571742d8288d0224fa55c584859b1f4c6e091d6e642b2326797831"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.5/reactor-cli_v1.20261214.5_darwin-amd64.tar.gz"
      sha256 "e565d53adc3fd7877a6474b6ea2fb39ffab56e775c68344b14e4f88fd032128a"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.5/reactor-cli_v1.20261214.5_linux-arm64.tar.gz"
      sha256 "20081e51f965fbdb1cdeda5393c493531329b11ca8bfbeee37133b338c5766b1"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.5/reactor-cli_v1.20261214.5_linux-amd64.tar.gz"
      sha256 "0983ac7a29f94afe7e415df0e074f55a1320288c1a6b8cb7bdc0664689d99b71"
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
