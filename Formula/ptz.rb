# Homebrew formula template; the release workflow fills in the @...@ fields
# and pushes the result to rasmus105/homebrew-tap.
class Ptz < Formula
  desc "View documents and images in the terminal"
  homepage "https://github.com/rasmus105/ptz"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/rasmus105/ptz/releases/download/v0.5.3/ptz-0.5.3-aarch64-macos.tar.gz"
      sha256 "20d01c388498649e715013475f761aad0ffe3e339f7ebfd59739f5de60fe5ec1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rasmus105/ptz/releases/download/v0.5.3/ptz-0.5.3-x86_64-linux.tar.gz"
      sha256 "343437fb744c919fae398f0555680e84bf0f6a8d1651d33e2df3444d8ab8740e"
    end
  end

  def install
    bin.install "bin/ptz"
    bash_completion.install "completions/ptz.bash" => "ptz"
    zsh_completion.install "completions/_ptz"
    fish_completion.install "completions/ptz.fish"
    pkgshare.install Dir["share/ptz/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ptz --version")
  end
end
