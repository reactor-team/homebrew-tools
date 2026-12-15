# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.1/reactor-cli_v1.20261215.1_darwin-arm64.tar.gz"
      sha256 "91dff5807fc671f85de29650bd8f20e936b98558738cb1c3e195e79a693f7d21"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.1/reactor-cli_v1.20261215.1_darwin-amd64.tar.gz"
      sha256 "d8d414a198216da748744d88bc29dba6688d99363126f36f2b6dfdba9361277f"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.1/reactor-cli_v1.20261215.1_linux-arm64.tar.gz"
      sha256 "f6af3b0f328e91217817051b42cafb2da2e94e824949433b24c6f0ff586b3ebd"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.1/reactor-cli_v1.20261215.1_linux-amd64.tar.gz"
      sha256 "4f8431b9e37c795bafa2357ee4da8062f41dfb210ee9a4a15368f3cfaac221b4"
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
