<ul>
    <li>Subtotal <span>{{config('global.default_currency_code')}} {{$cart['sub_total']}}</span></li>
    <li>Delivery Charge <span>{{config('global.default_currency_code')}} {{$cart['delivery_charge']}}</span></li>
    <li>Tax <span>{{config('global.default_currency_code')}} {{$cart['tax_amount']}}</span></li>
    <li>Grand Total <span>{{config('global.default_currency_code')}} {{$cart['grand_total']}}</span></li>
</ul>	