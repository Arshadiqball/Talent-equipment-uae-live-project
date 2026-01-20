<h2>My Profile</h2>
<div class="form-my-account">
    <form method="POST" class="form-profile" id="profile_form">
        @csrf
        <input type="hidden" value="{{ route('user.my_profile_update') }}" id="send_url" name="send_url">
        <input type="hidden" value="{{$user->id}}" id="id" name="id">
        <div class="col-lg-12 col-sm-12">
            <div class="avatar-upload mx-auto mb-4">
                <div class="avatar-edit">
                    <input type="file" id="imageUpload" name="user_image" accept=".png, .jpg, .jpeg" />
                    <label for="imageUpload">
                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512">
                            <path
                                d="M288 109.3V352c0 17.7-14.3 32-32 32s-32-14.3-32-32V109.3l-73.4 73.4c-12.5 12.5-32.8 12.5-45.3 0s-12.5-32.8 0-45.3l128-128c12.5-12.5 32.8-12.5 45.3 0l128 128c12.5 12.5 12.5 32.8 0 45.3s-32.8 12.5-45.3 0L288 109.3zM64 352H192c0 35.3 28.7 64 64 64s64-28.7 64-64H448c35.3 0 64 28.7 64 64v32c0 35.3-28.7 64-64 64H64c-35.3 0-64-28.7-64-64V416c0-35.3 28.7-64 64-64zM432 456a24 24 0 1 0 0-48 24 24 0 1 0 0 48z"
                            />
                        </svg>
                    </label>
                </div>
                <div class="avatar-preview">
                    <div id="imagePreview" style="background-image: url('{{$user->user_image}}');"></div>
                </div>
            </div>
        </div>
        <div class="form-group">
            <label>First name</label>
            <input type="text" name="first_name" value="{{$user->first_name}}" class="form-control" placeholder="First name" required>
        </div>
        <div class="form-group">
            <label>Last name</label>
            <input type="text" class="form-control" name="last_name" value="{{$user->last_name}}" placeholder="Last name" required>
        </div>
        {{--
        <div class="form-group">
            <label>Phone</label>
            <div class="row">
                <div class="col-md-3">
                    <select class="form-control select" name="dial_code" id="dial_code" required>
                        @if($countries->count() > 0) 
                            @foreach($countries as $country)
                            <option value="{{$country->dial_code}}" {{$user->dial_code == $country->dial_code ? 'selected' : ''}}>+{{$country->dial_code}} </option>
                            @endforeach 
                        @else 
                        @endif
                    </select>
                </div>
                <div class="col-md-9">
                    <input type="text" maxlength="12" oninput="this.value=this.value.replace(/[^0-9]/g,'');" class="form-control" id="phone" value="{{$user->phone}}" name="phone" placeholder="Mobile Number*" autocomplete="off" required />
                </div>
            </div>
        </div>
        --}}
        <!-- <div class="form-group">
            <label>Email</label>
            <input type="email" class="form-control" placeholder="Email">
        </div> -->
        <button type="submit">Update</button>
    </form>
</div>
@section('script')
<script>
            function readURL(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function(e) {
                    $('#imagePreview').css('background-image', 'url('+e.target.result +')');
                    $('#imagePreview').hide();
                    $('#imagePreview').fadeIn(650);
                }
                reader.readAsDataURL(input.files[0]);
            }
        }
        $("#imageUpload").change(function() {
            readURL(this);
        });
</script>
@endsection
