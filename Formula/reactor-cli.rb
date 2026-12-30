# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261230.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.2/reactor-cli_v1.20261230.2_darwin-arm64.tar.gz"
      sha256 "3260e657104847ab83ced31fb1a4b505467f4bd141b702ab61086808e04d28ee"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.2/reactor-cli_v1.20261230.2_darwin-amd64.tar.gz"
      sha256 "6812697a830dd5ce8efc7d69aec396a2de7b376156e4cc5b36761ba5eb880770"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.2/reactor-cli_v1.20261230.2_linux-arm64.tar.gz"
      sha256 "17f279cfbb79203521e122ca107703879825a14223abc33b90afa4ea5d6856da"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.2/reactor-cli_v1.20261230.2_linux-amd64.tar.gz"
      sha256 "6ee19b3bd542c54ac6d4dfc696dcd040a2266240a3d270ce5a61e2bbd5bec78e"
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
