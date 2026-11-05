.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CUserDisplay10OnscnTimerE:byte
extern _ZN12CUserDisplay14CurrentVehicleE:byte
extern _ZN12CUserDisplay9PlaceNameE:byte
extern _ZN14COnscreenTimer4InitEv:near
extern unk_ba18f8:byte
public _ZN12CUserDisplay4InitEv
.text segment byte public use32 'CODE'
_ZN12CUserDisplay4InitEv:
mov ecx, offset _ZN12CUserDisplay10OnscnTimerE
mov dword ptr ds:[_ZN12CUserDisplay9PlaceNameE], 0
mov word ptr ds:[unk_ba18f8], 0
call near ptr _ZN14COnscreenTimer4InitEv
mov dword ptr ds:[_ZN12CUserDisplay14CurrentVehicleE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
