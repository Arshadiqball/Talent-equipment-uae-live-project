<style>
    .select2-dropdown{
        border: 1px solid #00000058 !important;
        border-bottom-left-radius: 0px;
        border-bottom-right-radius: 0px;
    }
    .select2-container--default .select2-results>.select2-results__options{
        background: #ffffff;
        color: #000;
    }
    .select2-container--default .select2-results__option[aria-selected=true] {
        background: #FF08C9;
        color: #fff;
    }
    .select2-container--default .select2-selection--single{
        border: 0;
        background: transparent;
        height: 35px;
        color: #486a85;
        font-size: 13px;
        padding: 5px;
        border-bottom: 2px solid #00000058;
        border-radius: 0px;
    }
    .select2-search--dropdown{
        background: #fff;
    }
</style>

<div class="user-dashboard-content">
    <h3 class="text-center text-lg-start d-none">Change Mobile Number</h3>
    <!-- <div class="mt-4 mb-2 form-wrapper-my-account"> -->
    <div class="mb-2 form-wrapper-my-account">
        <form id="change-mobile-number-form">
            @csrf
                <input type="hidden" name="link" id="link" value="{{Request::get('link')}}"/>
            <div class="row">
                <div class="col-lg-4">
                    <div class="form-group">
                        <label for="" class="form-label">Dial Code</label>
                        <select name="dial_code" class="select2-interests">
                            @foreach($data['countries'] as $country)
                                <option value="{{$country->dial_code}}" {{auth()->user()->dial_code == $country->dial_code ? 'selected' : '' }}>{{$country->name}} ({{$country->dial_code}})</option>
                            @endforeach
                        </select>
                    </div>
                </div>
                <div class="col-lg-4">
                    <div class="form-group">
                        <label for="" class="form-label">New Mobile Number</label>
                        <input name="mobile" id="" type="text" maxlength="12" oninput="this.value=this.value.replace(/[^0-9]/g,'');" placeholder="new mobile number" value="{{auth()->user()->mobile}}" />
                    </div>
                </div>
                <input type="hidden" name="send_url" value="{{route('user.update-mobile')}}">
                <div class="col-lg-4 mt-4 mb-4 text-lg-start text-center">
                    <div class="form-group">
                        <button type="submit" class="btn-custom">Update Mobile Number</button>
                    </div>
                </div>
            </div>
        </form>
    </div>
</div>


