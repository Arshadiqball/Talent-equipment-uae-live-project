<div class="form-group">
    <div class='input-group time' >
        <label for="datepicker w-100">Select Drop Off Time
            
        </label>   
        <select name="time" class="form-select w-100 custom_nice_select drop_of_time_change">
	            <option value="">Select the time Slot</option>
                @if(isset($slots) && $request->date)
                @if($request->slug == 'day-care-reservations')
                    @php
                    $count = count($slots->slots);
                    @endphp
	                @foreach($slots->slots as $key => $slot)
                        @if($count > ($key + 1))
	                	  <option value="{{$slot}}">{{$slot}}</option>
                        @endif
	                @endforeach
                @else
                    @foreach($slots->slots as $slot)
                        <option value="{{$slot}}">{{$slot}}</option>
                    @endforeach
                @endif
                @endif
            </select> 
    </div>
 </div>