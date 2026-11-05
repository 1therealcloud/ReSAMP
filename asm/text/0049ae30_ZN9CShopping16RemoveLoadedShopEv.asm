.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN9CShopping13ms_shopLoadedE:byte
extern unk_8a61d8:byte
extern unk_a9a7c8:byte
public _ZN9CShopping16RemoveLoadedShopEv
public loc_49ae5f
.text segment byte public use32 'CODE'
_ZN9CShopping16RemoveLoadedShopEv:
mov eax, dword ptr ds:[unk_a9a7c8]
mov eax, dword ptr [eax*4 + unk_8a61d8]
push eax
mov byte ptr ds:[_ZN9CShopping13ms_shopLoadedE], 0
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
add esp, 4
cmp eax, -1
je short loc_49ae5f
add eax, 063E7h
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 4
loc_49ae5f:
mov dword ptr ds:[unk_a9a7c8], 0
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
