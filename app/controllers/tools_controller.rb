class ToolsController < ApplicationController
before_action :set_tool, only: [ :show, :update, :destroy ]

    def index
        render json: Tool.all
    end


    def show
        if @tool
            render json: @tool
        else
            render json: { error: "tool not found" }, status: :not_found
        end
    end


    def create
        @tool = Tool.new(tool_params)
        if @tool.save
            render json: @tool, status: :created
        else
            render json: @tool.errors, status: :unprocessable_entity
        end
    end


    def update
        if @tool.update(tool_params)
            render json: @tool
        else
            render json: @tool.errors, status: :unprocessable_entity
        end
    end


    def destroy
        @tool = Tool.find(params[:id])
        @tool.destroy
    end

    private

    def tool_params
    params.permit(:name, :serial_number, :status, :notes)
    end

    def set_tool
        @tool = Tool.find_by(id: params[:id])
    end
end
