.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceName7ProcessEv:near
extern _ZN12CUserDisplay10OnscnTimerE:byte
extern _ZN12CUserDisplay14CurrentVehicleE:byte
extern _ZN12CUserDisplay9PlaceNameE:byte
extern _ZN14COnscreenTimer7ProcessEv:near
extern _ZN15CCurrentVehicle7ProcessEv:near
public _ZN12CUserDisplay7ProcessEv
.text segment byte public use32 'CODE'
_ZN12CUserDisplay7ProcessEv:
mov ecx, offset _ZN12CUserDisplay9PlaceNameE
call near ptr _ZN10CPlaceName7ProcessEv
mov ecx, offset _ZN12CUserDisplay10OnscnTimerE
call near ptr _ZN14COnscreenTimer7ProcessEv
mov ecx, offset _ZN12CUserDisplay14CurrentVehicleE
jmp near ptr _ZN15CCurrentVehicle7ProcessEv
db 090h,090h
.text ends
end
