class Qsv < Formula
  desc "Ultra-fast CSV data-wrangling toolkit"
  homepage "https://qsv.dathere.com/"
  url "https://github.com/dathere/qsv/releases/download/30.0.0/qsv-30.0.0-aarch64-apple-darwin.zip"
  sha256 "96c1af729e4415ae554fba3937995f5facabebc5efc2f35be975a04fda05c5ad"
  license any_of: ["MIT", "Unlicense"]

  # dathere publishes no x86_64-apple-darwin asset as of 22.0.1
  depends_on arch: :arm64
  depends_on :macos

  # The release archives ship no completions, so pull them from the tagged source.
  resource "completions-bash" do
    url "https://raw.githubusercontent.com/dathere/qsv/30.0.0/contrib/completions/examples/qsv.bash"
    sha256 "16e9da5ed526d5c0e55059381199f7276498efc911cb049dc76b808214527bfc"

    livecheck do
      formula :parent
    end
  end

  resource "completions-zsh" do
    url "https://raw.githubusercontent.com/dathere/qsv/30.0.0/contrib/completions/examples/qsv.zsh"
    sha256 "71faf3bde0c0e8fb2cfb86be7d55b197c622bf91a9fbfa96c95734a8931349c0"

    livecheck do
      formula :parent
    end
  end

  resource "completions-fish" do
    url "https://raw.githubusercontent.com/dathere/qsv/30.0.0/contrib/completions/examples/qsv.fish"
    sha256 "fc2148cb307eb8679ac59b0cadd97451d7b902a332d14d53ca740d016f53b96e"

    livecheck do
      formula :parent
    end
  end

  def install
    bin.install "qsv"
    bin.install "qsvlite" if File.exist?("qsvlite")
    doc.install Dir["README*", "THIRD_PARTY_NOTICES.md"]

    resource("completions-bash").stage { bash_completion.install "qsv.bash" => "qsv" }
    resource("completions-zsh").stage { zsh_completion.install "qsv.zsh" => "_qsv" }
    resource("completions-fish").stage { fish_completion.install "qsv.fish" }
  end

  def caveats
    <<~EOS
      These are dathere's official prebuilt binaries, so unlike homebrew-core's
      qsv they include the Polars commands (sqlp, joinp, pivotp) and viz.

      They are also built with the self_update feature. Set QSV_NO_UPDATE=1 to
      stop qsv replacing the binary Homebrew manages:
        export QSV_NO_UPDATE=1
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qsv --version")

    (testpath/"t.csv").write("a,b\n1,2\n3,4\n")
    assert_equal "sa,sb\n4,6\n",
                 shell_output("#{bin}/qsv sqlp #{testpath}/t.csv " \
                              "'select sum(a) as sa, sum(b) as sb from _t_1'")
  end
end
