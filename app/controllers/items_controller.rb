class ItemsController < ApplicationController
  def create
    @gift_list = GiftList.find(params[:gift_list_id])
    @item = @gift_list.items.new(item_params)

    if @item.save
      redirect_to gift_list_path(@gift_list), notice: 'Item was successfully created.'
    else
      redirect_to gift_list_path(@gift_list), alert: 'Failed to create item.'
    end
  end

  private

  def item_params
    params.require(:item).permit(:name, :description)
  end
end
