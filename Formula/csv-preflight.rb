class CsvPreflight < Formula
  desc "Check CSV structure before importing"
  homepage "https://softpeanut.github.io/csv-preflight/"
  url "https://github.com/softpeanut/csv-preflight/archive/38f7a7de59de16b5f8bf01a1f82e617b70d2661b.tar.gz"
  version "0.6.0"
  sha256 "cc738d2b2c5487ba484ca0da8815fd7541d784ef38578e4d6d0c93830a58ee5f"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "cli.mjs"
    chmod 0755, libexec/"cli.mjs"
    bin.install_symlink libexec/"cli.mjs" => "csv-preflight"
  end

  test do
    (testpath/"input.csv").write("name,price\nshirt,20\n")
    system bin/"csv-preflight", testpath/"input.csv",
           "--output", testpath/"normalized.csv",
           "--report", testpath/"issues.csv"
    assert_match "name,price", (testpath/"normalized.csv").read
    assert_match "type,row,detail", (testpath/"issues.csv").read
  end
end
