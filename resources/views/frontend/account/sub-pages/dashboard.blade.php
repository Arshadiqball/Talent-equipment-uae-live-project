<h2>Dashboard</h2>
<div class="profile-details">
    

    <div class="row p-0">
        <div class="col-xl-4 col-md-6 mb-4 px-1">
            <a href="{{route('user.my_orders')}}" class="icon-card height-100 text-center orange" style="height:100%;">
                <div class="icon">
                    <i class="bx bxs-box"></i>
                </div>
                <div class="content m-0 text-left">
                    <h6 class="mb-0 text-left">My Orders</h6>
                    <h3>{{$my_orders ?? 0}}</h3>
                </div>
            </a>
        </div>
        
       
    </div>

    <div class="dashboard-details-box">
        <div class="row">
            <div class="cont-item col-md-6">
                <span class="label">First name</span>
                <h3 class="value">{{$user->first_name}}</h3>
            </div>
            <div class="cont-item col-md-6">
                <span class="label">Last name</span>
                <h3 class="value">{{$user->last_name}}</h3>
            </div>
            <div class="cont-item col-md-6 mb-0">
                <span class="label">Email Address</span>
                <h3 class="value">{{$user->email}}</h3>
            </div>
            <div class="cont-item col-md-6 mb-0">
                <span class="label">Phone Number</span>
                <h3 class="value">{{$user->dial_code}} {{$user->phone}}</h3>
            </div>
        </div>
    </div>
</div>
@section('script')

@endsection
