require "test_helper"

class ItemTest < ActiveSupport::TestCase
  setup do
    @item = items(:one)
    @large = items(:four)
  end

  test "base margherita price" do
    assert_equal(@item.price, 5)
  end

  test "large Salami price" do
    assert_equal(@large.price, 7.8)
  end

  test "adding an item changes price" do
    @item.additions << Ingredient.first
    assert_not_equal(@item.price, 5)
  end

  test "removing an item does not change price" do
    @item.removals << Ingredient.first
    assert_equal(@item.price, 5)
  end
end
