class Inventory
  attr_reader :stock, :reservations
  
  BASE_STOCK = {
    "A" => 10,
    "B" => 5,
    "C" => 0,
    "D" => 20,
    "E" => 15
  }.freeze

  def initialize
    @stock ||= BASE_STOCK.dup
    @reservations = {}
  end

  def reserve(request_id, sku, quantity)
    reservation = @reservations[request_id]

    if sku.nil? || !@stock.key?(sku)
      raise ArgumentError, "Invalid SKU: #{sku}"
    end

    if reservation.nil?
      unless quantity.is_a?(Integer) && quantity > 0
        raise ArgumentError, "Quantity must be a positive integer. Requested: #{quantity}"
      end

      if available(sku) < quantity
        raise ArgumentError, "Not enough stock available for SKU #{sku}. Requested: #{quantity}, Available: #{available(sku)}"
      end

      reservation = { 
        sku: sku, 
        quantity: quantity, 
        cancelled: false
      }
      @reservations[request_id] = reservation
      @stock[sku] -= quantity
    else
      if reservation[:sku] != sku || reservation[:quantity] != quantity
        raise ArgumentError, "Reservation already exists for request ID #{request_id} with different SKU or quantity"
      end
    end

    reservation
  end

  def cancel(request_id)
    reservation = @reservations[request_id]
    if reservation.nil?
      raise ArgumentError, "No reservation found for request ID #{request_id}"
    end

    return if reservation[:cancelled]

    @stock[reservation[:sku]] += reservation[:quantity]
    reservation[:cancelled] = true
  end

  def available(sku)
    raise ArgumentError, "Invalid SKU: #{sku}" unless @stock.key?(sku)
    @stock[sku]
  end

  def adjust_stock(sku, delta)
    raise ArgumentError, "Invalid SKU: #{sku}" unless @stock.key?(sku)
    raise ArgumentError, "Delta must be an integer" unless delta.is_a?(Integer)
    raise ArgumentError, "Stock cannot be negative" if @stock[sku] + delta < 0

    @stock[sku] += delta
  end
end