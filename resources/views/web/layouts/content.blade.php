@include('web.layouts.header')

@if(Request::is('/'))
@else
@include('web.layouts.subhead')
@endif

@yield('content')


@include('web.layouts.footer')
@include('web.layouts.script')
