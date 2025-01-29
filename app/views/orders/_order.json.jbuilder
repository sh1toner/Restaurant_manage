json.extract! order, :id, :table_id, :user_id, :status, :total, :created_at, :updated_at
json.url order_url(order, format: :json)
