require "application_system_test_case"

class ShipmentsTest < ApplicationSystemTestCase
  setup do
    @shipment = shipments(:one)
  end

  test "visiting the index" do
    visit shipments_url
    assert_selector "h1", text: "Shipments"
  end

  test "should create shipment" do
    visit shipments_url
    click_on "New shipment"

    fill_in "Delivered at", with: @shipment.delivered_at
    fill_in "Destination", with: @shipment.destination
    fill_in "Distance km", with: @shipment.distance_km
    fill_in "Estimated delivery", with: @shipment.estimated_delivery
    fill_in "Origin", with: @shipment.origin
    fill_in "Status", with: @shipment.status
    fill_in "Tracking number", with: @shipment.tracking_number
    fill_in "Warehouse", with: @shipment.warehouse_id
    fill_in "Weight kg", with: @shipment.weight_kg
    click_on "Create Shipment"

    assert_text "Shipment was successfully created"
    click_on "Back"
  end

  test "should update Shipment" do
    visit shipment_url(@shipment)
    click_on "Edit this shipment", match: :first

    fill_in "Delivered at", with: @shipment.delivered_at.to_s
    fill_in "Destination", with: @shipment.destination
    fill_in "Distance km", with: @shipment.distance_km
    fill_in "Estimated delivery", with: @shipment.estimated_delivery.to_s
    fill_in "Origin", with: @shipment.origin
    fill_in "Status", with: @shipment.status
    fill_in "Tracking number", with: @shipment.tracking_number
    fill_in "Warehouse", with: @shipment.warehouse_id
    fill_in "Weight kg", with: @shipment.weight_kg
    click_on "Update Shipment"

    assert_text "Shipment was successfully updated"
    click_on "Back"
  end

  test "should destroy Shipment" do
    visit shipment_url(@shipment)
    click_on "Destroy this shipment", match: :first

    assert_text "Shipment was successfully destroyed"
  end
end
