class Coldmemory < Formula
  include Language::Python::Virtualenv

  desc "Local-first AI agent memory with live file:line grounding and MCP"
  homepage "https://coldstack.dev"
  url "https://files.pythonhosted.org/packages/71/bc/0ada617a6c20ff029bd50e399836a478557d9f45acbb11834952796462c1/coldmemory-0.3.7.tar.gz"
  sha256 "f523a79582fcc9ff5e70e03f53e04be5a82b618d10be363bd0cad1f8256ab8dc"
  license "Apache-2.0"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    notes = testpath/"notes"
    store = testpath/"store"
    notes.mkpath
    (notes/"deploy-policy.md").write <<~MARKDOWN
      # Deploy Policy

      Production deploys run Friday at 15:00 UTC.
    MARKDOWN

    init_out = shell_output("#{bin}/coldmemory init #{notes} --store #{store}")
    assert_match "ColdMemory ready", init_out

    doctor_out = shell_output("#{bin}/coldmemory doctor --store #{store} --local-unsigned")
    assert_match "[OK] live_query:", doctor_out
  end
end
