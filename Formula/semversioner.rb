class Semversioner < Formula
  include Language::Python::Virtualenv

  desc "Semantic versioning management tool"
  homepage "https://github.com/raulgomis/semversioner"
  url "https://files.pythonhosted.org/packages/44/7b/fe46c2a59394f43fad25d98ce36c05c8728422374e7df82a551b79fead05/semversioner-3.1.1.tar.gz"
  sha256 "9b655e209df1bb0550e9cd3c148b25d24a494da3d37a553a4ad033d47dbbfe0c"
  license "MIT"
  head "https://github.com/raulgomis/semversioner.git", branch: "master"

  bottle do
    root_url "https://ghcr.io/v2/edspc/extended"
    manifest_sha256 "364d41a92be4409bcb7c92dcdbfea3ef019e40ab04c19409eabd0d0884cf5b61"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "df75da5c13fd5b6785e433dbc83024281fb666a358a9c6193d89d9f37dbe88a3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "18afadced5f9dfa125e85c17187ecba01b09ec1e534ede82111623fec6dfaaa7"
    sha256 cellar: :any,                 x86_64_linux:      "3829961dcc77472d0a369378d0748d51d1a7b741dfdcbd841c98142a3bb8caf8"
  end

  depends_on "python@3.14"

  resource "click" do
    url "https://files.pythonhosted.org/packages/45/37/edbf1b0707709013c0cf2e8317e03d97ed29bf4cac709fe328904ae92a38/click-8.5.1.tar.gz"
    sha256 "9bbfada76703fd1d784b83eea012e3e8c6a001a876543ef104fa56aaaeb072b4"
  end

  resource "jinja2" do
    url "https://files.pythonhosted.org/packages/df/bf/f7da0350254c0ed7c72f3e33cef02e048281fec7ecec5f032d4aac52226b/jinja2-3.1.6.tar.gz"
    sha256 "0137fb05990d35f1275a587e9aee6d56da821fc83491a0fb838183be43f66d6d"
  end

  resource "markupsafe" do
    url "https://files.pythonhosted.org/packages/38/9b/e422a865e1d5d57d0e509b4e0bf1c1a70a7f6382c29a5aa428df994c8bc8/markupsafe-3.0.4.tar.gz"
    sha256 "2e9ad7dd851bf45fab9f75cbff4cb493fee9979e8d8c7c9c3ee119022518edd6"
  end

  resource "packaging" do
    url "https://files.pythonhosted.org/packages/c3/75/ffb1dc0ed12352139fb4ca0e3fde4325a23e3d0f3f40efe89717bc4f557b/packaging-26.4.tar.gz"
    sha256 "c4b671c41ddb9bf26e543c37723610d28fb6bf7affc4da17cf048d419d2c062a"
  end

  def install
    virtualenv_install_with_resources

    generate_completions_from_executable(bin/"semversioner", shell_parameter_format: :click)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/semversioner --version")

    system bin/"semversioner", "add-change", "-t", "minor", "-d", "Initial release"
    system bin/"semversioner", "release"
    assert_match "0.1.0", shell_output("#{bin}/semversioner current-version").strip
  end
end
