# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261219.3"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.3/reactor-cli_v1.20261219.3_darwin-arm64.tar.gz"
      sha256 "83e42b729e82a17abb506916a8d640ed2db2c572a43601823708d849c34424af"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.3/reactor-cli_v1.20261219.3_darwin-amd64.tar.gz"
      sha256 "60090ad58b70d7af235efe723dea47a53ac7eab24171e8b8c4d62f2e05609e89"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.3/reactor-cli_v1.20261219.3_linux-arm64.tar.gz"
      sha256 "717b6e94492cdd07720ab20deab535ac30983163ac7ca04dde498338dd7f4e60"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261219.3/reactor-cli_v1.20261219.3_linux-amd64.tar.gz"
      sha256 "f6bb5ae5213704d84172e38304ffc10ed2c408abd9928d520f4337944f860baa"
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
