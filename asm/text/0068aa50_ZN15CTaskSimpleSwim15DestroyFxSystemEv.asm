.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
public _ZN15CTaskSimpleSwim15DestroyFxSystemEv
public loc_68aa66
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleSwim15DestroyFxSystemEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 05Ch]
test ecx, ecx
je short loc_68aa66
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 05Ch], 0
loc_68aa66:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
