require "test_helper"

class ToolsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @tool = tools(:one)
  end

  test "should get index" do
    get tools_url, as: :json
    assert_response :success
  end

  test "should create tool" do
    assert_difference("Tool.count") do
      post tools_url, params: { tool: { name: @tool.name, notes: @tool.notes, serial_number: @tool.serial_number, status: @tool.status } }, as: :json
    end

    assert_response :created
  end

  test "should show tool" do
    get tool_url(@tool), as: :json
    assert_response :success
  end

  test "should update tool" do
    patch tool_url(@tool), params: { tool: { name: @tool.name, notes: @tool.notes, serial_number: @tool.serial_number, status: @tool.status } }, as: :json
    assert_response :success
  end

  test "should destroy tool" do
    assert_difference("Tool.count", -1) do
      delete tool_url(@tool), as: :json
    end

    assert_response :no_content
  end
end
