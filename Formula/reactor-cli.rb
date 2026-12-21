# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261221.13"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.13/reactor-cli_v1.20261221.13_darwin-arm64.tar.gz"
      sha256 "4b239fce997df853f02777bad60fd67771baa1994b915b6328976bb45f23d465"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.13/reactor-cli_v1.20261221.13_darwin-amd64.tar.gz"
      sha256 "fa92225ead409631f4e4ae05566c62df356965e1ae4cfdbb18608622b1c8aebe"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.13/reactor-cli_v1.20261221.13_linux-arm64.tar.gz"
      sha256 "95b1cbb263967900613f3a39592592ba68d040711b0740cd1d39299aa55a7718"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.13/reactor-cli_v1.20261221.13_linux-amd64.tar.gz"
      sha256 "0337a4bab25ba71dd6fffdedbc5cdae8ca91d7bf3cef68461bc2925f393c5bef"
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
