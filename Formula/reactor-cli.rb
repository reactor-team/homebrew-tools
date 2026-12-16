# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261216.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.2/reactor-cli_v1.20261216.2_darwin-arm64.tar.gz"
      sha256 "4e285a56575ad7e6cdd153304ac9934dd5cd4568fbc8fe85e809d097dcbbc0ff"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.2/reactor-cli_v1.20261216.2_darwin-amd64.tar.gz"
      sha256 "c6bcebce9d5bc85d647c0f4515a3ffc7a35fd8c6096bd41846e153bf20530ed5"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.2/reactor-cli_v1.20261216.2_linux-arm64.tar.gz"
      sha256 "27061f4a7f2a32b3a1e5de09fb853488aedcdd8fe84a7e0bd541e22da791206b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.2/reactor-cli_v1.20261216.2_linux-amd64.tar.gz"
      sha256 "fc67a80ad3af59272826d6842a9d35fc72da75428ba6fee9a833396710424bed"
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
