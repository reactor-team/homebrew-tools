# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261205.5"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261205.5/reactor-cli_v1.20261205.5_darwin-arm64.tar.gz"
      sha256 "1c419763af07e03b74211cfc2c6b2ac153f9bddd2e32ce87b42061bf99b52365"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261205.5/reactor-cli_v1.20261205.5_darwin-amd64.tar.gz"
      sha256 "ced3ff60e2afe620a73172235c8e4184a760a3b7c743fac6e47b6fc55f8a9be2"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261205.5/reactor-cli_v1.20261205.5_linux-arm64.tar.gz"
      sha256 "475a1c6d6b898ab73eadeeb1e69b20ec8a88e836719ee291b249b31bb4783c29"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261205.5/reactor-cli_v1.20261205.5_linux-amd64.tar.gz"
      sha256 "ed8fe2d501d6baaed300688a38f5077be56334388defac06429868d40e54cbb2"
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
