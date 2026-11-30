# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261130.27"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.27/reactor-cli_v1.20261130.27_darwin-arm64.tar.gz"
      sha256 "b912857f2dc41f1fc9cc4806cef8a35d1d104b5eb2d80ffdbe5711bd6db47c7a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.27/reactor-cli_v1.20261130.27_darwin-amd64.tar.gz"
      sha256 "1085a9d459dde6d7faf35fcba1dce542cf5900a3730f6451a18d8ac3ae1d84a0"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.27/reactor-cli_v1.20261130.27_linux-arm64.tar.gz"
      sha256 "6cf3c2f82efd4fc84d74ae6ab7f0cd30e3a1aff9ed02c3ea58f9c5e4f66a1066"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.27/reactor-cli_v1.20261130.27_linux-amd64.tar.gz"
      sha256 "2093a35689f8d8817ed64b6dcfeb54eca507eee9cfaac4891e8f41b2fb500403"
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
