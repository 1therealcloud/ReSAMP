.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c10RemoveHeadEv:near
public _ZN11FxManager_c11GetParticleEa
public loc_4a93cd
.text segment byte public use32 'CODE'
_ZN11FxManager_c11GetParticleEa:
mov al, byte ptr [esp + 4]
test al, al
je short loc_4a93cd
xor eax, eax
ret 4
loc_4a93cd:
add ecx, 01Ch
call near ptr _ZN6List_c10RemoveHeadEv
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
