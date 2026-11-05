.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
public _ZN18CTaskSimpleJetPack17StopJetPackEffectEv
public loc_67ba26
public loc_67ba39
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleJetPack17StopJetPackEffectEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 064h]
test ecx, ecx
je short loc_67ba26
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 064h], 0
loc_67ba26:
mov ecx, dword ptr [esi + 068h]
test ecx, ecx
je short loc_67ba39
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 068h], 0
loc_67ba39:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
