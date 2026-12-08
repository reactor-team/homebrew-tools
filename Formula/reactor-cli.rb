# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.33"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.33/reactor-cli_v1.20261208.33_darwin-arm64.tar.gz"
      sha256 "e55e692054a52f736952f86ad67e4c4919aec4f1f910a13fe8584bceeca543b9"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.33/reactor-cli_v1.20261208.33_darwin-amd64.tar.gz"
      sha256 "3765cddfd9714d2b49900695c81b82a5cc2369e6cc3d0ef58d9bd8b1890728cc"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.33/reactor-cli_v1.20261208.33_linux-arm64.tar.gz"
      sha256 "bd0c9afb16574e6e8ccf003539e73bd8934230b7fc9deaf0cfd81ac73b887b69"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.33/reactor-cli_v1.20261208.33_linux-amd64.tar.gz"
      sha256 "72c4e0109e8bb951a68d0ab12d958b664668ea047efd85bfb94cdfee8107c8c8"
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
