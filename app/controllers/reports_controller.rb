class ReportsController < ApplicationController
  def sales
    @sales = Order.group_by_day(:created_at).sum(:total)
  end

  def dish_performance
    @dish_performance = OrderItem.joins(:dish).group('dishes.name').sum(:quantity)
  end

  def waiter_performance
    @waiter_performance = Order.joins(:user).group('users.email').sum(:total)
  end

  def sales_dish_performance
    @sales = Order.group_by_day(:created_at).sum(:total)
    @dish_performance = OrderItem.joins(:dish).group('dishes.name').sum(:quantity)
  end
end