 <div class="form-group">
    <label>Select Doctor</label>
    <select name="doctor_id" class="form-select custom_nice_select change_doctor_id">
        <option value="">Select the doctor</option>

        @if(isset($doctors) && $request->date && $request->time_slot)
            @foreach($doctors as $row)
                <option value="{{$row->id}}">{{$row->name}}</option>
            @endforeach
        @endif
    </select>
</div>