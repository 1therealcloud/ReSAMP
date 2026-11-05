.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14GetFirstObjectP7RwFrame:near
extern _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici:near
public _ZN4CPed18ResetGunFlashAlphaEv
public loc_5df506
.text segment byte public use32 'CODE'
_ZN4CPed18ResetGunFlashAlphaEv:
mov eax, dword ptr [ecx + 04F8h]
test eax, eax
je short loc_5df506
push eax
call near ptr _Z14GetFirstObjectP7RwFrame
add esp, 4
test eax, eax
je short loc_5df506
push 0
push eax
mov byte ptr [eax + 2], 0
call near ptr _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici
add esp, 8
loc_5df506:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
