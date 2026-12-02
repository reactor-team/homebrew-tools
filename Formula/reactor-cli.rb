# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261202.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.1/reactor-cli_v1.20261202.1_darwin-arm64.tar.gz"
      sha256 "5343b76183b97bec65b83a057a8d8e9639b3996442c33a294776d709d633f590"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.1/reactor-cli_v1.20261202.1_darwin-amd64.tar.gz"
      sha256 "110328f7e49220967bbd1f7e5435be4e5e5a3f9be517c1b1924fc5cb378b472e"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.1/reactor-cli_v1.20261202.1_linux-arm64.tar.gz"
      sha256 "7d1daaae9651a11ab3a943d5a04c859d291d22ac2fcecd9022986b929dec22c6"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.1/reactor-cli_v1.20261202.1_linux-amd64.tar.gz"
      sha256 "ebeb80212456ccf9b187f468625ed78d5baf89f3c79a3fad8de4f79cc7412507"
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
