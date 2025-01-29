json.extract! inventory, :id, :ingredient, :quantity, :created_at, :updated_at
json.url inventory_url(inventory, format: :json)
