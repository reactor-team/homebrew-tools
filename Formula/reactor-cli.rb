# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261201.9"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.9/reactor-cli_v1.20261201.9_darwin-arm64.tar.gz"
      sha256 "982d4bf00c8baf4f9f907936610d992920239cb908c7c9c0328ceb9beacab2db"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.9/reactor-cli_v1.20261201.9_darwin-amd64.tar.gz"
      sha256 "3f91d32e73da43e3c71e96780a8f43d4289d2aa1c08e48f60155937b50ab02f8"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.9/reactor-cli_v1.20261201.9_linux-arm64.tar.gz"
      sha256 "bf3ee95f9beec66bb0a98508958b4d6a45046f249fec143c3693c1bfa0f3f847"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.9/reactor-cli_v1.20261201.9_linux-amd64.tar.gz"
      sha256 "937108d6f638ba2cc478c147f9cd07cf49439cec57658671eaf54f645463f083"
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
