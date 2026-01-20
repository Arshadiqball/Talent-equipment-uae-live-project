
<div class="col-lg-12 col-md-12">
                                <div class="form-group">
                                    <!-- <input type="text" class="form-control"> -->
                                    <select name="time_slot" class="form-select js-example-basic-single">
                                        <option value="">Select</option>
                                        @php $slotes  = config('global.slote_timing'); @endphp
                                        @foreach($slotes as $k=>$vl)
                                        <option value="{{$vl['id']}}">{{$vl['time']}}</option>
                                        @endforeach
                                        <!-- <option value="2">1:00 pm - 5:00 pm</option>
                                        <option value="3">Whole day</option> -->
                                     <!--   @if(!empty($slots->date_data->slote))
                                       @if($slots->date_data->slote == 1 || $slots->date_data->slote == 3)
                                       <option value="1">9:00 am - 1:00 pm</option>
                                       @endif
                                       @if($slots->date_data->slote == 2 || $slots->date_data->slote == 3)
                                       <option value="2">1:00 pm - 5:00 pm</option>
                                       @endif
                                       @if($slots->date_data->slote == 3)
                                       <option value="3">Whole day</option>
                                       @endif
                                       @endif -->
                                      </select>
                                </div>
                            </div>

<input type="hidden" id='slot_price' value="{{(int)$slots->price}}">
@if((int)$slots->filled_slots > 0)
    @for ($filled_slots = 1; $filled_slots <= (int)$slots->filled_slots; $filled_slots++)
        <label class="container-slot">
            <input type="checkbox" name="slots" disabled />
            <span for="checkmark" class="checkmark"></span>
        </label>
    @endfor
@endif
@if((int)$slots->available_slots > 0)
    @for ($available_slots = 1; $available_slots <= (int)$slots->available_slots; $available_slots++)
        <label class="container-slot">
            <input name="seats[]" class="select_slots" type="checkbox"  value="{{$available_slots}}"  />
            <span for="checkmark" class="checkmark" ></span>
        </label>
    @endfor
@endif
<!--   <label class="container-slot">
    <input name="slots" type="checkbox">
    <span class="checkmark"></span>
  </label> -->
<!-- 
 
  
  <label class="container-slot">
    <input name="slots" type="checkbox">
    <span class="checkmark"></span>
  </label>
  <label class="container-slot">
    <input name="slots" type="checkbox">
    <span class="checkmark"></span>
  </label>
  <label class="container-slot">
    <input name="slots" type="checkbox">
    <span class="checkmark"></span>
  </label>
  <label class="container-slot">
    <input name="slots" type="checkbox" disabled>
    <span class="checkmark"></span>
  </label>
  <label class="container-slot">
    <input name="slots" type="checkbox" disabled>
    <span class="checkmark"></span>
  </label> -->

