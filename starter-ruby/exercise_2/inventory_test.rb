ENV["MT_NO_PLUGINS"] = "1"
require "minitest/autorun"
require_relative "inventory"

class InventoryTest < Minitest::Test
  def test_reserve_and_available
    inventory = Inventory.new

    Inventory::BASE_STOCK.each do |sku, quantity|
      assert_equal quantity, inventory.available(sku)
    end

    inventory.reserve("req1", "A", 3)
    inventory.reserve("req2", "B", 2)

    assert_equal 7, inventory.available("A")
    assert_equal 3, inventory.available("B")
    assert_equal 0, inventory.available("C")
    assert_equal 20, inventory.available("D")
    assert_equal 15, inventory.available("E")

    inventory.cancel("req1")

    assert_equal 10, inventory.available("A")
    assert_equal 3, inventory.available("B")
    assert_equal 0, inventory.available("C")
    assert_equal 20, inventory.available("D")
    assert_equal 15, inventory.available("E")

    inventory.cancel("req2")

    assert_equal 10, inventory.available("A")
    assert_equal 5, inventory.available("B")
    assert_equal 0, inventory.available("C")
    assert_equal 20, inventory.available("D")
    assert_equal 15, inventory.available("E")
  end

  def test_reserve_and_cancel
    inventory = Inventory.new

    expected = { sku: "A", quantity: 5, cancelled: false }
    assert_equal expected, inventory.reserve("req1", "A", 5)
    assert_equal 5, inventory.available("A")

    inventory.cancel("req1")
    assert_equal 10, inventory.available("A")
    
    expected[:cancelled] = true
    assert_equal expected, inventory.reserve("req1", "A", 5)
    assert_equal 10, inventory.available("A")

    inventory.reserve("req2", "A", 5)
    assert_equal 5, inventory.available("A")
  end

  def test_repeating_cancel_does_not_release_twice
    inventory = Inventory.new

    inventory.reserve("req1", "A", 5)
    assert_equal 5, inventory.available("A")

    inventory.cancel("req1")
    assert_equal 10, inventory.available("A")

    inventory.cancel("req1")
    assert_equal 10, inventory.available("A")
  end

  def test_retry_request_id_returns_original_reservation
    inventory = Inventory.new

    expected = { sku: "A", quantity: 5, cancelled: false }
    assert_equal expected, inventory.reserve("req1", "A", 5)
    assert_equal 5, inventory.available("A")

    assert_equal expected, inventory.reserve("req1", "A", 5)
    assert_equal 5, inventory.available("A")
  end

  def test_retry_request_id_diff_payload_raises_conflict
    inventory = Inventory.new

    expected = { sku: "A", quantity: 5, cancelled: false }
    assert_equal expected, inventory.reserve("req1", "A", 5)
    assert_equal 5, inventory.available("A")

    assert_raises(ArgumentError) do
      inventory.reserve("req1", "B", 2)
    end

    assert_equal 5, inventory.available("A")
    assert_equal 5, inventory.available("B")
  end

  def test_overdraft_sku_amount_raises_error
    inventory = Inventory.new

    assert_equal 10, inventory.available("A")

    assert_raises(ArgumentError) do
      inventory.reserve("req1", "A", 15)
    end
  end

  def test_quantity_must_be_a_positive_integer
    inventory = Inventory.new

    assert_equal 10, inventory.available("A")

    assert_raises(ArgumentError) { inventory.reserve("req1", "A", 0) }
    assert_raises(ArgumentError) { inventory.reserve("req1", "A", -5) }
    assert_raises(ArgumentError) { inventory.reserve("req1", "A", 1.1) }
    assert_raises(ArgumentError) { inventory.reserve("req1", "A", nil) }
    assert_raises(ArgumentError) { inventory.reserve("req1", "A", "") }

    assert_equal 10, inventory.available("A")

    inventory.reserve("req1", "A", 10)
    assert_equal 0, inventory.available("A")
  end

  def test_reserve_unknown_sku_raises_error
    inventory = Inventory.new

    assert_raises(ArgumentError) do |e|
      inventory.reserve("req1", "Z", 5)
    end
  end

  def test_cancel_unknown_request_id_raises_error
    inventory = Inventory.new

    assert_raises(ArgumentError) do |e|
      inventory.cancel("unknown_req")
    end
  end

  def test_retry_returns_exiting_before_validation
    inventory = Inventory.new

    expected = { sku: "A", quantity: 10, cancelled: false }
    assert_equal expected, inventory.reserve("req1", "A", 10)
    assert_equal 0, inventory.available("A")

    assert_equal expected, inventory.reserve("req1", "A", 10)
    assert_equal 0, inventory.available("A")
  end

  def test_available_for_unknown_sku_raises_error
    inventory = Inventory.new

    assert_raises(ArgumentError) do |e|
      inventory.available("Z")
    end
  end

  def test_adjust_stock
    inventory = Inventory.new

    assert_equal 10, inventory.available("A")
    assert_equal 7, inventory.adjust_stock("A", -3)
    assert_equal 7, inventory.available("A")
    assert_equal 12, inventory.adjust_stock("A", 5)
    assert_equal 12, inventory.available("A")

    assert_raises(ArgumentError) do
      inventory.adjust_stock("Z", 5)
    end

    assert_raises(ArgumentError) do
      inventory.adjust_stock("A", "invalid_delta")
    end

    assert_raises(ArgumentError) do
      inventory.adjust_stock("A", -13)
    end

    assert_equal 0, inventory.adjust_stock("A", -12)
    assert_equal 0, inventory.available("A")

    expected = { sku: "A", quantity: 1, cancelled: false }
    assert_equal 1, inventory.adjust_stock("A", 1)
    assert_equal 1, inventory.available("A")
    assert_equal expected, inventory.reserve("req1", "A", 1)
    assert_equal 1, inventory.adjust_stock("A", 1)
    assert_equal true, inventory.cancel("req1")
    expected[:cancelled] = true
    assert_equal expected, inventory.reserve("req1", "A", 1)
  end
end