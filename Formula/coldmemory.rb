class Coldmemory < Formula
  include Language::Python::Virtualenv

  desc "Local-first AI agent memory with live file:line grounding and MCP"
  homepage "https://coldstack.dev"
  url "https://files.pythonhosted.org/packages/10/10/c7c9caa41be70e8726495080010bffdb4881753df975780ac3543d671bf9/coldmemory-0.4.0.tar.gz"
  sha256 "fd6ff06cee3dcef7fcfd42746101bfe29c8b586b52b9212efbb22a171b400c42"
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
