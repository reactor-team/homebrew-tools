# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261202.3"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.3/reactor-cli_v1.20261202.3_darwin-arm64.tar.gz"
      sha256 "8841fefa0cb0b7d414a83b2facc3a9833645c72ce581e01dc89d8a17bf808cc9"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.3/reactor-cli_v1.20261202.3_darwin-amd64.tar.gz"
      sha256 "6790c2bae7123091cef56410f91206c9c3fcbfa15b88289cf6c346e98dc988ec"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.3/reactor-cli_v1.20261202.3_linux-arm64.tar.gz"
      sha256 "1bf67115076d5039ca7c22fa7af9ae94d725e06aca5ce8ce15866319fcfe3523"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.3/reactor-cli_v1.20261202.3_linux-amd64.tar.gz"
      sha256 "e4f6aaeac999e1203dfb4ec28056e7c89c25502f58d19036e0c6dfb7897d181a"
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
