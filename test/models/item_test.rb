require "test_helper"

class ItemTest < ActiveSupport::TestCase
  setup do
    @item = items(:one)
    @large = items(:four)
  end

  test "base margherita price" do
    assert_equal(5, @item.price)
  end

  test "large Salami price" do
    assert_equal(7.8, @large.price)
  end

  test "adding an item changes price" do
    @item.additions << Ingredient.first
    assert_not_equal(5, @item.price)
  end

  test "removing an item does not change price" do
    @item.removals << Ingredient.first
    assert_equal(5, @item.price)
  end
end
