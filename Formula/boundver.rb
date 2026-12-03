class Boundver < Formula
  desc "A Git-aware lockfile and CI check for contracts shared across components"
  homepage "https://github.com/yzm1/boundver"
  url "https://github.com/yzm1/boundver/releases/download/v0.19.0/boundver-0.19.0.pyz"
  sha256 "ad7dbce9784f27eb0a04acfc775335676b393dd6e00533f6bccd289ee122ef95"
  license "MIT"

  depends_on "python@3.14"

  def install
    python = formula_opt_bin("python@3.14")/"python3.14"
    bin.mkpath
    system python, "-m", "zipapp", "boundver-0.19.0.pyz",
           "--output", bin/"boundver", "--python", python
  end

  test do
    assert_match "0.19.0", shell_output("#{bin}/boundver --version")
  end
end
