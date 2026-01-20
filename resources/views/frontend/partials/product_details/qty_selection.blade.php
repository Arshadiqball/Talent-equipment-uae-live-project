<div class="input-counter" id="input-counter_1">
    <span class="minus-btn"><i class="bx bx-minus"></i></span>
    <input type="text" class="qty_selection_input" form="add_to_cart_form" name="quantity" value="1" max="{{$product['stock_quantity']}}" min="1" />
    <span class="plus-btn"><i class="bx bx-plus"></i></span>
</div>	
<button type="submit" form="add_to_cart_form" class="default-btn add_to_cart"><span>Add to Cart</span></button>
<input type="hidden" value="{{$product['stock_quantity']}}" class="max_qty" min="0" />