# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261201.7"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.7/reactor-cli_v1.20261201.7_darwin-arm64.tar.gz"
      sha256 "41339e50d73e99a4fc2fdea49722df5251ad50d1d6058c7a28f9977ddaa34933"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.7/reactor-cli_v1.20261201.7_darwin-amd64.tar.gz"
      sha256 "da28405634ac92560199c7701667f81fb5200db176839b28eecbc819ed895ebd"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.7/reactor-cli_v1.20261201.7_linux-arm64.tar.gz"
      sha256 "c2a9fbe2b79c9db4a8e06f838d1c398cc579f9d37c7b6de1a433858ffecdca2b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.7/reactor-cli_v1.20261201.7_linux-amd64.tar.gz"
      sha256 "0dfdf475356d71ba19b76ccb8a3e03df1e6e4f99006a5c041d992de5cb51be4a"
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
