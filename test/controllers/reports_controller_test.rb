require "test_helper"

class ReportsControllerTest < ActionDispatch::IntegrationTest
  test "should get sales_dish_performance" do
    get reports_sales_dish_performance_url
    assert_response :success
  end

  test "should get waiter_performance" do
    get reports_waiter_performance_url
    assert_response :success
  end
end
