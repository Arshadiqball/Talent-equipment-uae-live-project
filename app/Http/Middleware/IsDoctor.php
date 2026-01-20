<?php

namespace App\Http\Middleware;

use Closure;

class IsDoctor
{
    /**
     * Handle an incoming request.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \Closure  $next
     * @return mixed
     */
    public function handle($request, Closure $next)
    {
        if(!auth()->check()){
            return redirect()->route('doctor.d_login',['link'=>url()->full()]);
        }
        if(auth()->check() && auth()->user()->role != '5'){
            return redirect()->back();
        }
        return $next($request);
    }
}
