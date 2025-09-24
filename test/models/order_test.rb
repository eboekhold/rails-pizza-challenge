require "test_helper"

class OrderTest < ActiveSupport::TestCase
  setup do
    @order = orders(:one)
  end

  test "two margheritas price" do
    assert_equal(@order.price, 10)
  end
end
