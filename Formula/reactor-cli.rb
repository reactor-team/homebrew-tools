# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.3"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.3/reactor-cli_v1.20261215.3_darwin-arm64.tar.gz"
      sha256 "0809e66f086068fc4e90e2989fd549bea7c3959c213e46073bf94859a446b881"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.3/reactor-cli_v1.20261215.3_darwin-amd64.tar.gz"
      sha256 "867047e6de74a7bb431081089794116f914eaec077209b0af2f526b753ebf8fe"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.3/reactor-cli_v1.20261215.3_linux-arm64.tar.gz"
      sha256 "b121a762ca9e95afe7b21cce61756d6bf3abadbbb22aae2ea6586cb29df03597"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.3/reactor-cli_v1.20261215.3_linux-amd64.tar.gz"
      sha256 "a4730bfd32482f37f105ff12ae9808f0e3b31dd21a9515314f980949f73a8b0f"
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
