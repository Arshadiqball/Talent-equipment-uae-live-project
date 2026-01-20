@if($product['regular_price'] > $product['sale_price'])
<span class="new-price">{{config('global.default_currency_code')}} {{$product['sale_price']}}</span>
<span class="old-price">{{config('global.default_currency_code')}} {{$product['regular_price']}}</span>
@else
<span class="new-price">{{config('global.default_currency_code')}} {{$product['sale_price']}}</span>
@endif