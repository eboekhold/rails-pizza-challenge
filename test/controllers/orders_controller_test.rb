require "test_helper"

class OrdersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @order = orders(:one)
  end

  test "should get index" do
    get orders_url
    assert_response :success
  end

  test "should update order" do
    patch order_url(@order), params: { order: { state: @order.state } }
    assert_redirected_to order_url(@order)
  end
end
