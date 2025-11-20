class UpdateLineItemUnitPriceDatatype < ActiveRecord::Migration[7.1]
  def up
    execute <<-SQL
      UPDATE line_items SET unit_price = unit_price * 100;
    SQL
    change_column :line_items, :unit_price, :integer
  end

  def down
    change_column :line_items, :unit_price, :decimal
    execute <<-SQL
      UPDATE line_items SET unit_price = unit_price / 100;
    SQL
  end
end
