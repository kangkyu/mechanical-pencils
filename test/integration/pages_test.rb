require "test_helper"

class PagesTest < ActionDispatch::IntegrationTest
  test "privacy policy is public" do
    get privacy_path
    assert_response :success
    assert_select "h1", "Privacy Policy"
    assert_select "title", "Privacy Policy | mechanicalpencilsguide.com"
  end

  test "terms of service is public" do
    get terms_path
    assert_response :success
    assert_select "h1", "Terms of Service"
  end

  test "support page is public and links to the legal pages" do
    get support_path
    assert_response :success
    assert_select "h1", "Support"
    assert_select "article a[href=?]", privacy_path
    assert_select "article a[href=?]", terms_path
  end

  test "footer links to legal pages" do
    get root_path
    assert_select "footer a[href=?]", privacy_path
    assert_select "footer a[href=?]", terms_path
    assert_select "footer a[href=?]", support_path
  end
end
