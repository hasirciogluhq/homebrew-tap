# Written by the release workflow of hasirciogluhq/atellar (scripts/release/formula.sh).
class Atellar < Formula
  desc "Multi-cluster container orchestrator"
  homepage "https://github.com/hasirciogluhq/atellar"
  version "2.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/hasirciogluhq/atellar/releases/download/v2.1.0/atellar_2.1.0_darwin_arm64.tar.gz"
      sha256 "2b0a614279d4d9043163dd522706762d6567d5dd1a6b0159bf2a6c7aeafc036a"
    end
    on_intel do
      url "https://github.com/hasirciogluhq/atellar/releases/download/v2.1.0/atellar_2.1.0_darwin_amd64.tar.gz"
      sha256 "62112340a69cb8131c288ab695445479a80a31d129e6fac18ad3ec20b2445b69"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hasirciogluhq/atellar/releases/download/v2.1.0/atellar_2.1.0_linux_arm64.tar.gz"
      sha256 "8370358565bb60a94222d664909ef4fbc837e416fe1574362d45f5a98dc20f05"
    end
    on_intel do
      url "https://github.com/hasirciogluhq/atellar/releases/download/v2.1.0/atellar_2.1.0_linux_amd64.tar.gz"
      sha256 "a08b1cdcea60e31780f0d26a2c78a0f02a0cddf58a6aade7fd73db4d0481cace"
    end
  end

  def install
    bin.install "atellar"
    generate_completions_from_executable(bin/"atellar", "completion")
  end

  def caveats
    on_linux do
      <<~EOS
        This is for the operator commands. The services of a Hub, a Manager or a node
        run /usr/local/bin/atellar: install that with install.sh of the release.
      EOS
    end
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/atellar version").strip
  end
end
