<h2>My Orders</h2>
<div class="tab-pane-block-link">
    <div class="card">
        @if(count($my_orders))
        <div class="order-main-filters d-none">
            <form>
                <!-- <div class="orders-search">
                    <input type="search" placeholder="Search Order..." />
                    <button type="submit">
                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512">
                            <path
                                d="M416 208c0 45.9-14.9 88.3-40 122.7L502.6 457.4c12.5 12.5 12.5 32.8 0 45.3s-32.8 12.5-45.3 0L330.7 376c-34.4 25.2-76.8 40-122.7 40C93.1 416 0 322.9 0 208S93.1 0 208 0S416 93.1 416 208zM208 352c79.5 0 144-64.5 144-144s-64.5-144-144-144S64 128.5 64 208s64.5 144 144 144z"
                            />
                        </svg>
                    </button>
                </div> -->
                <!-- <div class="shop-product-fillter">
                    <div class="totall-product">
                        <p>We found totel <strong class="text-brand">29</strong> orders</p>
                    </div>
                    <div class="sort-by-product-area">
                        <div class="form-group custom-form-select">
                            <label>Show</label>
                            <select name="cars" class="form-select js-example-basic-single custom-select">
                                <option>10</option>
                                <option value="20">20</option>
                                <option value="30">30</option>
                                <option value="40">40</option>
                                <option value="All">All</option>
                            </select>
                        </div>
                        <div class="form-group custom-form-select">
                            <label>Order Time</label>
                            <select name="cars" class="form-select js-example-basic-single custom-select">
                                <option>Last 30 Days</option>
                                <option value="20">2022</option>
                                <option value="30">2021</option>
                                <option value="40">2020</option>
                            </select>
                        </div>
                    </div>
                </div> -->
                <div class="order-status-filter-blocks d-none">
                    <div class="order-filtr-flex">
                        <div class="checkbox-design-rounded">
                            <input type="radio" name="filterStatus" />
                            <button class="cstm-filter-btn">All Orders</button>
                        </div>
                        <div class="checkbox-design-rounded">
                            <input type="radio" name="filterStatus" />
                            <button class="cstm-filter-btn">Delivered</button>
                        </div>
                        <div class="checkbox-design-rounded">
                            <input type="radio" name="filterStatus" />
                            <button class="cstm-filter-btn">Cancelled</button>
                        </div>
                        <div class="checkbox-design-rounded">
                            <input type="radio" name="filterStatus" />
                            <button class="cstm-filter-btn">Returned</button>
                        </div>
                        <div class="checkbox-design-rounded">
                            <input type="radio" name="filterStatus" />
                            <button class="cstm-filter-btn">Buy Again</button>
                        </div>
                        <div class="checkbox-design-rounded">
                            <input type="radio" name="filterStatus" />
                            <button class="cstm-filter-btn">Order Status</button>
                        </div>
                    </div>
                </div>
            </form>
        </div>
        <div class="oders-main-sections d-none">
            @foreach($my_orders as $row)
                <div class="oders-main-blocks delivered">
                    <div class="order-hdr d-flex">
                        <p>ORDER PLACED <span class="order-value">{{$row->booking_date ? date('d F y',strtotime($row->booking_date)) :''}}</span></p>
                        <p>TOTAL<span class="order-value">{{config('global.default_currency_code')}} {{$row->grand_total}}</span></p>
                        <!-- <p>SHIP TO <span class="order-value">Rosie</span></p> -->
                        <p>ORDER <span class="order-no">{{$row->ord_no}}</span> <a href="{{url('order_details',$row->order_id)}}" class="order-link-value">View Details</a></p>
                    </div>
                    <div class="row">
                        @foreach($row->products as $p_row)
                            <div class="col-xl-4 col-lg-4 col-md-4 col-sm-4">
                                <div class="product-list-small animated animated">
                                    <figure class="col-md-3 col-sm-12 mb-0">
                                        <a href="{{route('products_details',$p_row->product_id)}}"><img src="{{$p_row->images[0] ?? ''}}" alt="" /></a>
                                    </figure>
                                </div>
                            </div>
                            {{--
                            <div class="col-xl-6 col-lg-6 col-md-12 col-sm-12 product-list-small">
                                <div class="product-price text-right">
                                    @if($p_row->inventory->regular_price > $p_row->inventory->sale_price)
                                    <span class="new-price">{{config('global.default_currency_code')}} {{$p_row->inventory->sale_price}}</span>
                                    <span class="old-price">{{config('global.default_currency_code')}} {{$p_row->inventory->regular_price}}</span>
                                    @else
                                    <span class="new-price">{{config('global.default_currency_code')}} {{$p_row->inventory->sale_price}}</span>
                                    @endif
                                </div>
                            </div>
                            --}}
                        @endforeach
                    </div>
                    <div class="row">
                        <div class="col-xl-8 col-lg-8 col-md-12 col-sm-12 mt-4">
                            <div class="order-status">
                                @if($row->status == 0)
                                <p class="refund circle-dot">{{$row->status_text}} </p>
                                @elseif($row->status == 0)
                                @else
                                <p class="delivered circle-dot">{{$row->status_text}} </p>
                                    <p class="order-p-status">Your order status has been  changed to <b>{{$row->status_text}}</b> on {{$row->updated_at ? time_to_uae($row->updated_at,'d F y h:i A') :''}}</p>
                                @endif
                            </div>
                        </div>
                        <div class="col-xl-4 col-lg-4 col-md-12 col-sm-12 mt-4">
                            <div class="order-status-actions">
                                @if($row->status == 4)
                                <!-- <a href="{{url('product-review')}}" class="product-eview mr-10">Write a Product Review</a> -->
                                @endif
                                {{--<a href="pet-product-list.html" class="buy-it-again">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512">
                                        <path
                                            d="M386.3 160H336c-17.7 0-32 14.3-32 32s14.3 32 32 32H464c17.7 0 32-14.3 32-32V64c0-17.7-14.3-32-32-32s-32 14.3-32 32v51.2L414.4 97.6c-87.5-87.5-229.3-87.5-316.8 0s-87.5 229.3 0 316.8s229.3 87.5 316.8 0c12.5-12.5 12.5-32.8 0-45.3s-32.8-12.5-45.3 0c-62.5 62.5-163.8 62.5-226.3 0s-62.5-163.8 0-226.3s163.8-62.5 226.3 0L386.3 160z"
                                        />
                                    </svg>
                                    Buy It Again
                                </a>--}}
                            </div>
                        </div>
                    </div>
                </div>
                
            @endforeach

            
            
            <!--product grid-->
            <div class="pagination-area mt-20 mb-20 d-none">
                <nav aria-label="Page navigation example">
                    <ul class="pagination justify-content-start">
                        <li class="page-item">
                            <a class="page-link" href="#">
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 448 512">
                                    <path
                                        d="M9.4 233.4c-12.5 12.5-12.5 32.8 0 45.3l160 160c12.5 12.5 32.8 12.5 45.3 0s12.5-32.8 0-45.3L109.2 288 416 288c17.7 0 32-14.3 32-32s-14.3-32-32-32l-306.7 0L214.6 118.6c12.5-12.5 12.5-32.8 0-45.3s-32.8-12.5-45.3 0l-160 160z"
                                    />
                                </svg>
                            </a>
                        </li>
                        <li class="page-item"><a class="page-link" href="#">1</a></li>
                        <li class="page-item active"><a class="page-link" href="#">2</a></li>
                        <li class="page-item"><a class="page-link" href="#">3</a></li>
                        <li class="page-item"><a class="page-link dot" href="#">...</a></li>
                        <li class="page-item"><a class="page-link" href="#">6</a></li>
                        <li class="page-item">
                            <a class="page-link" href="#">
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 448 512">
                                    <path
                                        d="M438.6 278.6c12.5-12.5 12.5-32.8 0-45.3l-160-160c-12.5-12.5-32.8-12.5-45.3 0s-12.5 32.8 0 45.3L338.8 224 32 224c-17.7 0-32 14.3-32 32s14.3 32 32 32l306.7 0L233.4 393.4c-12.5 12.5-12.5 32.8 0 45.3s32.8 12.5 45.3 0l160-160z"
                                    />
                                </svg>
                            </a>
                        </li>
                    </ul>
                </nav>
            </div>
        </div>
        <div class="table-responsive">
            <table class="table">
                <thead>
                    <tr class="table-dark">
                        <th scope="col">Order Number</th>
                        <th scope="col">ORDER DATE</th>
                        <th scope="col">TOTAL</th>
                        <th scope="col">STATUS</th>
                        <th scope="col">ACTION</th>
                    </tr>
                </thead>
                <tbody>
                @foreach($my_orders as $row)
                    <tr>
                        <th>
                            <span class="order-no">{{$row->ord_no}}</span>
                        </th>
                        <td>
                            <span class="order-value">{{$row->booking_date ? date('d F y',strtotime($row->booking_date)) :''}}</span>
                        </td>
                        <td>
                            <span class="order-value">{{config('global.default_currency_code')}} {{$row->grand_total}}</span>
                        </td>
                        <td>
                            <div class="order-status">
                                @if($row->status == 0)
                                <p class="badge bg-warning">{{$row->status_text}} </p>
                                @elseif($row->status == 0)
                                @else
                                <p class="badge bg-success">{{$row->status_text}} </p>
                                    <p class="order-p-status mb-0 mt-1 d-none" style="max-width:250px;">Your order status has been  changed to <b>{{$row->status_text}}</b> on {{$row->updated_at ? time_to_uae($row->updated_at,'d F y h:i A') :''}}</p>
                                @endif
                            </div>
                        </td>
                        <td>
                            <a href="{{url('order_details',$row->order_id)}}" class="order-link-value">View Details</a>
                        </td>
                    </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
        @else
        <div class="text-center mt-4">
            <img src="{{asset('homepage')}}/assets/images/no_orders_found.png" class="img-fluid mb-4" width="300" alt="">
        </div>
        @endif
    </div>
</div>


@section('script')
    

    @if(session('response'))
        <script>

                Swal.fire(
                    'Submitted!',
                    '{{ session('response') }}',
                    'success'
                );

        </script>
    @endif
    @if(session('fail'))
        <script>

                Swal.fire(
                    'Already added.',
                    '{{ session('fail') }}',
                    'fail'
                );

        </script>
    @endif

@endsection

