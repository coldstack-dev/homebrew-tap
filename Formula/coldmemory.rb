class Coldmemory < Formula
  include Language::Python::Virtualenv

  desc "Local-first AI agent memory with live file:line grounding and MCP"
  homepage "https://coldstack.dev"
  url "https://files.pythonhosted.org/packages/ac/08/5b691bc2d3bd9bbe4ec54df65e8dc70bd51da4d6e43cc2fbe3fd357308b4/coldmemory-0.4.2.tar.gz"
  sha256 "2f8d9b04ada990a0bc469bcc176d62320aff964a93be4253485c0aab18330311"
  license "Apache-2.0"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    demo_out = shell_output("#{bin}/coldmemory demo --json")
    assert_match '"passed": true', demo_out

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
