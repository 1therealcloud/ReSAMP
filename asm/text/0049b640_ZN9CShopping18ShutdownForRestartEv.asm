.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN9CShopping13ms_bHasBoughtE:byte
extern _ZN9CShopping13ms_shopLoadedE:byte
extern _ZN9CShopping20ms_numPriceModifiersE:byte
extern unk_8a61d8:byte
extern unk_a9a7c8:byte
public _ZN9CShopping18ShutdownForRestartEv
public loc_49b66f
.text segment byte public use32 'CODE'
_ZN9CShopping18ShutdownForRestartEv:
mov eax, dword ptr ds:[unk_a9a7c8]
mov eax, dword ptr [eax*4 + unk_8a61d8]
push eax
mov byte ptr ds:[_ZN9CShopping13ms_shopLoadedE], 0
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
add esp, 4
cmp eax, -1
je short loc_49b66f
add eax, 063E7h
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 4
loc_49b66f:
push edi
mov ecx, 08Ch
xor eax, eax
mov edi, offset _ZN9CShopping13ms_bHasBoughtE
rep stosd
mov dword ptr ds:[unk_a9a7c8], 0
mov dword ptr ds:[_ZN9CShopping20ms_numPriceModifiersE], 0
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
