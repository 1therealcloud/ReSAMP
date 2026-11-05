.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer13ms_fTimeScaleE:byte
public _ZN10CPlayerPed15ClearAdrenalineEv
public loc_60a094
.text segment byte public use32 'CODE'
_ZN10CPlayerPed15ClearAdrenalineEv:
mov eax, dword ptr [ecx + 0480h]
test byte ptr [eax + 034h], 2
je short loc_60a094
mov ecx, dword ptr [eax + 03Ch]
test ecx, ecx
je short loc_60a094
mov dword ptr [eax + 03Ch], 0
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], 03F800000h
loc_60a094:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
