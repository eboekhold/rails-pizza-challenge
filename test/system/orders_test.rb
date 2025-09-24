require "application_system_test_case"

class OrdersTest < ApplicationSystemTestCase
  setup do
    @order = orders(:one)
  end

  test "visiting the index" do
    visit orders_url
    assert_selector "h1", text: "Orders"

    # shows at least one order
    assert_text "ID:"

    # shows at least one item
    assert_text "Pineapple"
    assert_text "Large"
  end

  test "should complete Order" do
    visit orders_url

    assert_text "ID:"

    click_on "Complete", match: :first

    assert_no_text "ID:"
    assert_text "Order was successfully completed"
  end
end
