 <div class="form-group">
    <label>Select Preferred Groomer</label>
    <select name="groomer_id" class="form-select custom_nice_select change_doctor_id">
        <option value="">Select the groomer</option>

        @if(isset($groomers) && $request->date && $request->time_slot)
            @foreach($groomers as $row)
                <option value="{{$row->id}}">{{$row->name}}</option>
            @endforeach
        @endif
    </select>
</div>