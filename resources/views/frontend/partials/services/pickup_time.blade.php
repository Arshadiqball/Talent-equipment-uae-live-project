<div class="form-group">
    <div class='input-group time' >
        <label for="datepicker w-100">Select Pick-Up Time</label> 
            <select name="pick_up_time" class="form-select custom_nice_select picker w-100">
	            <option value="">Select the time Slot</option>
                @if(isset($slots) && $request->date)
	                @foreach($slots->slots as $slot)
	                	<option value="{{$slot}}">{{$slot}}</option>
	                @endforeach
                @endif
            </select>
           
    </div>
 </div>