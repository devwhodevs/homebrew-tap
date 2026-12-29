class Engraph < Formula
  desc "Local semantic search for Obsidian vaults"
  homepage "https://github.com/devwhodevs/engraph"
  url "https://github.com/devwhodevs/engraph/archive/refs/tags/v1.7.4.tar.gz"
  sha256 "4a42685b2e9f3969bae68da7e67fbd901c9d1d4b373905e479a7e6004e2047f2"
  license "MIT"

  depends_on "cmake" => :build
  depends_on "rust" => :build
  depends_on "openssl@3" => :build

  def install
    # llama.cpp vendored cpp-httplib does not compile against OpenSSL 4 (const X509_NAME).
    ENV["OPENSSL_ROOT_DIR"] = Formula["openssl@3"].opt_prefix
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "engraph", shell_output("#{bin}/engraph --help")
  end
end
