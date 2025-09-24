require "test_helper"

class OrderTest < ActiveSupport::TestCase
  setup do
    @order = orders(:one)
    @discounted = orders(:discounted)
  end

  test "two margheritas price without discount" do
    assert_equal(10, @order.price)
  end

  test "one margherita with 5% applied discount" do
    assert_equal(4.75, @discounted.price)
  end
end
