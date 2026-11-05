.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN10CPlayerPed25Clear3rdPersonMouseTargetEv
public loc_609ee9
.text segment byte public use32 'CODE'
_ZN10CPlayerPed25Clear3rdPersonMouseTargetEv:
push esi
lea esi, [ecx + 079Ch]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_609ee9
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_609ee9:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
