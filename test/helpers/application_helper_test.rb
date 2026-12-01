require "test_helper"

class ApplicationHelperTest < ActionView::TestCase
  test "safe_external_url allows http and https URLs" do
    assert_equal "https://example.com/a?b=1", safe_external_url("https://example.com/a?b=1")
    assert_equal "http://example.com", safe_external_url(" http://example.com ")
  end

  test "safe_external_url rejects other schemes and junk" do
    assert_nil safe_external_url("javascript:alert(1)")
    assert_nil safe_external_url("JAVASCRIPT:alert(1)")
    assert_nil safe_external_url("data:text/html,hi")
    assert_nil safe_external_url("//evil.example.com")
    assert_nil safe_external_url("example.com")
    assert_nil safe_external_url("http://")
    assert_nil safe_external_url("not a url")
    assert_nil safe_external_url("")
    assert_nil safe_external_url(nil)
  end

  test "safe_link_to keeps http(s) URLs and replaces others with #" do
    assert_dom_equal %(<a class="x" href="https://example.com">Site</a>),
      safe_link_to("Site", "https://example.com", class: "x")
    assert_dom_equal %(<a href="#">Bad</a>), safe_link_to("Bad", "javascript:alert(1)")
    assert_dom_equal %(<a href="#">None</a>), safe_link_to("None", nil)
  end

  test "safe_link_to supports the block form" do
    assert_dom_equal %(<a href="https://example.com">Shop</a>), safe_link_to("https://example.com") { "Shop" }
    assert_dom_equal %(<a href="#">Shop</a>), safe_link_to("javascript:alert(1)") { "Shop" }
  end
end
