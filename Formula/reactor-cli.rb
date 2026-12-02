# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261202.9"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.9/reactor-cli_v1.20261202.9_darwin-arm64.tar.gz"
      sha256 "98ce40480d280179c1d55d3f32109695694d1f0b9ba2feaaa58039840fdbb372"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.9/reactor-cli_v1.20261202.9_darwin-amd64.tar.gz"
      sha256 "3af30442a9d58798569cbb1920020abb520889ac48f2c39d5d1855a0eeb57093"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.9/reactor-cli_v1.20261202.9_linux-arm64.tar.gz"
      sha256 "fe05206e03afb6c0ef1cd1ba37f3b64b539d1682f9419d04aa53f28d7a2e3bdd"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.9/reactor-cli_v1.20261202.9_linux-amd64.tar.gz"
      sha256 "01375f48bdfaec91197c9aaed2ce4a2f217cef901c8417252fd7f8888372e4a9"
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
