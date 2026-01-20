@foreach($cart['cart_items'] as $key => $row)
<tr>
    <td> <a href="#!" class="remove deletecart btn bg-danger text-white mx-auto" data-cart_id="{{$row->id}}"><i class='bx bx-trash ' ></i></a></td>
    <td class="product-thumbnail">
        <a href="{{route('products_details',$row['product_details']['product_id'])}}">
            <img src="{{$row['product_details']['product_image']}}" alt="item">
            <h3>{{$row['product_details']['product_name']}}</h3>
        </a>
    </td>
    <td>{{config('global.default_currency_code')}} {{$row['product_details']['sale_price']}}</td>
    <td class="product-quantity">
        <div class="input-counter" >
		    <span class="minus-btn updatecart" data-type="deduct" data-cart_id="{{$row->id}}" data-max="{{$row['product_details']['stock_quantity']}}"><i class="bx bx-minus"></i></span>

		    <input type="text"  min="1" class="qty_selection_input-{{$row->id}}" form="add_to_cart_form" name="quantity" value="{{$row->quantity}}" max="{{$row['product_details']['stock_quantity']}}" />
		    <span class="plus-btn updatecart" data-type="add" data-cart_id="{{$row->id}}" data-max="{{$row['product_details']['stock_quantity']}}"><i class="bx bx-plus"></i></span>
		</div>	
		<input type="hidden" value="{{$row['product_details']['stock_quantity']}}" class="max_qty" min="0" />
    </td>
    <td>{{config('global.default_currency_code')}} {{$row['product_details']['total_amount']}}</td>
</tr>
@endforeach