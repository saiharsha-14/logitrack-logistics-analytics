require "test_helper"

class ShipmentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @shipment = shipments(:one)
  end

  test "should get index" do
    get shipments_url
    assert_response :success
  end

  test "should get new" do
    get new_shipment_url
    assert_response :success
  end

  test "should create shipment" do
    assert_difference("Shipment.count") do
      post shipments_url, params: { shipment: { delivered_at: @shipment.delivered_at, destination: @shipment.destination, distance_km: @shipment.distance_km, estimated_delivery: @shipment.estimated_delivery, origin: @shipment.origin, status: @shipment.status, tracking_number: @shipment.tracking_number, warehouse_id: @shipment.warehouse_id, weight_kg: @shipment.weight_kg } }
    end

    assert_redirected_to shipment_url(Shipment.last)
  end

  test "should show shipment" do
    get shipment_url(@shipment)
    assert_response :success
  end

  test "should get edit" do
    get edit_shipment_url(@shipment)
    assert_response :success
  end

  test "should update shipment" do
    patch shipment_url(@shipment), params: { shipment: { delivered_at: @shipment.delivered_at, destination: @shipment.destination, distance_km: @shipment.distance_km, estimated_delivery: @shipment.estimated_delivery, origin: @shipment.origin, status: @shipment.status, tracking_number: @shipment.tracking_number, warehouse_id: @shipment.warehouse_id, weight_kg: @shipment.weight_kg } }
    assert_redirected_to shipment_url(@shipment)
  end

  test "should destroy shipment" do
    assert_difference("Shipment.count", -1) do
      delete shipment_url(@shipment)
    end

    assert_redirected_to shipments_url
  end
end
