# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261202.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.4/reactor-cli_v1.20261202.4_darwin-arm64.tar.gz"
      sha256 "48938ec4a5044087d78a01ef82f7635a8ba210affe5e73517e41bb5fc9af8c45"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.4/reactor-cli_v1.20261202.4_darwin-amd64.tar.gz"
      sha256 "95b7d8732d58f605682fdd956267b4f80a34eb3032b707236294f5c65e023dde"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.4/reactor-cli_v1.20261202.4_linux-arm64.tar.gz"
      sha256 "b188a5e8c1194fcb572f7ca2e22098134856c519568bd71e8790f931ccd5a15a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.4/reactor-cli_v1.20261202.4_linux-amd64.tar.gz"
      sha256 "bb557b27ffe3e729bff688b6bed3a73ed452a286791b36d0b1bb0f7f6fab8ad5"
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
