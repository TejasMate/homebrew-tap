class Freebuff < Formula
  desc "Free AI coding assistant"
  homepage "https://freebuff.com/"
  version "0.2.39"

  on_macos do
    on_arm do
      url "https://github.com/CodebuffAI/codebuff-community/releases/download/freebuff-v#{version}/freebuff-darwin-arm64.tar.gz"
      sha256 "ecbfe5a6c92635149c4b86a15ef8a1b87298af4bb9f9a3af2751dcf928f242f3"
    end
    on_intel do
      url "https://github.com/CodebuffAI/codebuff-community/releases/download/freebuff-v#{version}/freebuff-darwin-x64.tar.gz"
      sha256 "46cb5d7d9938e942173a6b8baa1294d3f201a42511c5908b59d3a763738b1755"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodebuffAI/codebuff-community/releases/download/freebuff-v#{version}/freebuff-linux-arm64.tar.gz"
      sha256 "812dd8bf7d75dedea5b663e60addc8a816320be9da085e106e0a27228a8bf61c"
    end
    on_intel do
      url "https://github.com/CodebuffAI/codebuff-community/releases/download/freebuff-v#{version}/freebuff-linux-x64.tar.gz"
      sha256 "838488035fc9af0fc3f032088db4334b5a1493e3476339e6c0a445d4880fa16d"
    end
  end

  def install
    libexec.install "freebuff", "tree-sitter.wasm"
    bin.write_exec_script libexec/"freebuff"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/freebuff --version")
  end
end
