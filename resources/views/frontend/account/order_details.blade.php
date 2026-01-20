 <div class="card">
                  <div class="card-header" id="headingOne">
                    <h2 class="mb-0">
                      <button class="btn btn-link btn-block text-left" type="button" data-toggle="collapse" data-target="#collapseOne" aria-expanded="true" aria-controls="collapseOne">
                        Order detail
                      </button>
                    </h2>
                  </div>
              
                  <div id="collapseOne" class="collapse show" aria-labelledby="headingOne" data-parent="#accordionExample">
                    <div class="card-body">
                        <p>Order ID: <b>{{$my_order->ord_no}}</b></p>
                        <p style="font-size: 14px;">Order Date and Time: {{$my_order->booking_date ? date('d F Y h:i A',strtotime(time_to_uae($my_order->booking_date))) :''}}</p>
                        <span class="badge badge-pill badge-primary">{{$my_order->status_text}}</span>
                    </div>
                  </div>
                </div>
                <div class="card">
                  <div class="card-header" id="headingTwo">
                    <h2 class="mb-0">
                      <button class="btn btn-link btn-block text-left collapsed" type="button" data-toggle="collapse" data-target="#collapseTwo" aria-expanded="false" aria-controls="collapseTwo">
                        Product List <b>({{count($my_order->products)}})</b>
                      </button>
                    </h2>
                  </div>
                  <div id="collapseTwo" class="collapse" aria-labelledby="headingTwo" data-parent="#accordionExample">
                    <div class="card-body px-0">
                      
                        <div class="service-two products-grid-sec cart-product-list p-0">
                            <div class="row">
                               
                    @foreach($my_order->products as $key => $row)
                                <div class="col-lg-12 col-sm-12">
                                    <div class="item">
                                        <div class="image">
                                            <a href="{{route('product_details',$row['slug'])}}"><img src="{{$row['image']}}" alt=""></a>
                                        </div>
                                        
                                        <div class="lower-content">
                                            <h3><a href="{{route('product_details',$row['slug'])}}">{{$row['product_name']}}</a></h3>
                                            <!-- <p class="spec">Size: 15 x 20 ft</p> -->
                                            <div class="d-flex justify-content-between">
                                                <p class="price">{{config('global.default_currency_code')}} {{$row['grand_total']}}</p>
                                                <p class="qtys">{{$row['quantity']}} Qty</p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                @endforeach
                               
                            </div>
                        </div>
                    </div>
                  </div>
                </div>
                <div class="card">
                  <div class="card-header" id="headingThree">
                    <h2 class="mb-0">
                      <button class="btn btn-link btn-block text-left collapsed" type="button" data-toggle="collapse" data-target="#collapseThree" aria-expanded="false" aria-controls="collapseThree">
                        Shipping Address
                      </button>
                    </h2>
                  </div>
                  <div id="collapseThree" class="collapse" aria-labelledby="headingThree" data-parent="#accordionExample">
                    <div class="card-body px-0">
                      
                        <div class="service-two products-grid-sec cart-product-list p-0">
                            <div class="item m-0">
                                <div class="lower-content">
                                    <h3><a href="#" style="pointer-events: none;">{{$address->address_type}}</a></h3>
                                    <div class="d-flex justify-content-between">
                                        <p class="price"><address>{{$address->location}}<br/>{{$address->area_name}}</br>{{$address->state_name}}</br>{{$address->country_name}}</address>   </p>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                  </div>
                </div>
                <div class="card">
                  <div class="card-header" id="headingThree">
                    <h2 class="mb-0">
                      <button class="btn btn-link btn-block text-left collapsed" type="button" data-toggle="collapse" data-target="#collapseFour" aria-expanded="false" aria-controls="collapseFour">
                        Price Details
                      </button>
                    </h2>
                  </div>
                  <div id="collapseFour" class="collapse" aria-labelledby="headingFour" data-parent="#accordionExample">
                    <div class="card-body">
                        
                           <!-- Post Widget -->
                            <div class="widget-content">
                                <ul>   
                                    <li class="d-flex justify-content-between">Sub total <span>{{config('global.default_currency_code')}} {{$my_order->total}}</span></li>
                                    <li class="d-flex justify-content-between">Tax <span>{{config('global.default_currency_code')}} {{$my_order->vat}}</span></li>
                                    <li class="d-flex justify-content-between">Delivery Charge <span>{{config('global.default_currency_code')}} {{$my_order->delivery_charge}}</span></li>
                                    <!-- <li class="d-flex justify-content-between">Offer <span>AED 300.00</span></li> -->
                                    <li class="d-flex justify-content-between">Grand total <span class="bold">{{config('global.default_currency_code')}} {{$my_order->grand_total}}</span></li>
                                </ul>
                            </div>

                    </div>
                  </div>
                </div>

                 <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
           @if($my_order->status != config('global.order_status_cancelled') && $my_order->status == config('global.order_status_pending'))
          <button type="button" class="btn btn-primary cancelorder" order-id="{{$my_order->order_id}}">Cancel Order</button>
          @endif
        </div>



