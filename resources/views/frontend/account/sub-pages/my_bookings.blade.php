<h2>My Bookings</h2>
<!-- Start Wishlist Area -->

@if(count($my_bookings))
<div class="wishlist-area current-orders ptb-30">
    <div class="">
        <form>
            <div class="wishlist-table table-responsive">
                <table class="table table-bordered">
                    <thead>
                        <tr class="table-dark">
                            <th>Booking #</th>
                            <th>Service</th>
                            <th>Status</th>
                            <th>Date</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($my_bookings as $row)
                        <tr>
                            <td class="product-price">{{$row->booking_number}}</td>
                            <td><a href="{{route('user.booking_details',$row->id)}}">{{$row->service}}</a></td>
                            <td class="product-stock-status">
                                <!-- <span class="in-stock"><i class='bx bx-check-circle'></i> {{$row->status_text}} </span> -->
                                @if($row->status_text == 'Pending') 
                                <span class="badge bg-dark fw-bold fs-6 py-2 px-2">{{$row->status_text}}</span>
                                @endif
                                @if($row->status_text == 'Quote Received') 
                                <!-- //quote sent -->
                                <span class="badge bg-dark fw-bold fs-6 py-2 px-2">{{$row->status_text}}</span>
                                @endif
                                @if($row->status_text == 'Quote Accepted') 
                                <!-- //quote accepted -->
                                <span class="badge bg-success fw-bold fs-6 py-2 px-2">{{$row->status_text}}</span>
                                @endif
                                @if($row->status_text == 'Request Rejected') 
                                <!-- //reject -->
                                <span class="badge bg-danger fw-bold fs-6 py-2 px-2">{{$row->status_text}}</span>
                                @endif
                                @if($row->status_text == 'Paid') 
                                <!-- //paid -->
                                <span class="badge bg-success fw-bold fs-6 py-2 px-2">{{$row->status_text}}</span>
                                @endif
                                @if($row->status_text == 'Confirmed') 
                                <!-- //confirmed by admin -->
                                <span class="badge bg-success fw-bold fs-6 py-2 px-2">{{$row->status_text}}</span>
                                @endif
                            </td>
                            <td class="product-price">{{$row->booking_date ?? ''}}</td>
                            <td>
                                <a href="{{route('user.booking_details',$row->id)}}" class="default-btn"><span>View details</span></a>
                            </td>
                            <!-- <td><a href="wishlist.html" class="remove"><i class='bx bx-trash-alt'></i></a></td> -->
                        </tr>
                        @endforeach

                    </tbody>
                </table>
            </div>
        </form>
    </div>
</div>
<!-- End Wishlist Area -->
@else
        <div class="text-center mt-4">
            <img src="{{asset('homepage')}}/assets/images/no_bookings_found.png" class="img-fluid mb-4" width="300" alt="">
        </div>
    @endif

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

