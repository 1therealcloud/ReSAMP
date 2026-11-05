.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
public _ZN12CAnimManager22GetAnimationBlockIndexEPKc
public loc_4d39a5
.text segment byte public use32 'CODE'
_ZN12CAnimManager22GetAnimationBlockIndexEPKc:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
add esp, 4
test eax, eax
jne short loc_4d39a5
or eax, 0FFFFFFFFh
ret
loc_4d39a5:
sub eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
sar eax, 5
ret
db 090h,090h
.text ends
end
