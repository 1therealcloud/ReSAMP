.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern unk_8a61d8:byte
extern unk_a9a7c8:byte
public _sub_49AC90
public loc_49acb8
.text segment byte public use32 'CODE'
_sub_49AC90:
mov eax, dword ptr ds:[unk_a9a7c8]
mov eax, dword ptr [eax*4 + unk_8a61d8]
push eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
add esp, 4
cmp eax, -1
je short loc_49acb8
add eax, 063E7h
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 4
loc_49acb8:
mov dword ptr ds:[unk_a9a7c8], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
