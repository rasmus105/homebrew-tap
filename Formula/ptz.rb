# Homebrew formula template; the release workflow fills in the @...@ fields
# and pushes the result to rasmus105/homebrew-tap.
class Ptz < Formula
  desc "View documents and images in the terminal"
  homepage "https://github.com/rasmus105/ptz"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/rasmus105/ptz/releases/download/v0.5.2/ptz-0.5.2-aarch64-macos.tar.gz"
      sha256 "ce299e0df491835abf0bde221ec472ef1af288282a6ff2939f832c1778f47bbf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rasmus105/ptz/releases/download/v0.5.2/ptz-0.5.2-x86_64-linux.tar.gz"
      sha256 "f3bde540c46560033e1d781493188cb2f056162430539812585c054c4cb45940"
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
