.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN9CShopping13ms_bHasBoughtE:byte
extern _ZN9CShopping17ms_priceModifiersE:byte
extern _ZN9CShopping18ms_numBuyableItemsE:byte
extern _ZN9CShopping20ms_numPriceModifiersE:byte
public _ZN9CShopping4LoadEv
public loc_5d3e61
public loc_5d3e7a
.text segment byte public use32 'CODE'
_ZN9CShopping4LoadEv:
push esi
push 4
push offset _ZN9CShopping20ms_numPriceModifiersE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr ds:[_ZN9CShopping20ms_numPriceModifiersE]
add esp, 8
xor esi, esi
test eax, eax
jbe short loc_5d3e7a
push edi
mov edi, offset _ZN9CShopping17ms_priceModifiersE
loc_5d3e61:
push 8
push edi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr ds:[_ZN9CShopping20ms_numPriceModifiersE]
add esp, 8
inc esi
add edi, 8
cmp esi, eax
jb short loc_5d3e61
pop edi
loc_5d3e7a:
push 4
push offset _ZN9CShopping18ms_numBuyableItemsE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr ds:[_ZN9CShopping18ms_numBuyableItemsE]
push eax
push offset _ZN9CShopping13ms_bHasBoughtE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 010h
mov al, 1
pop esi
ret
db 090h,090h,090h
.text ends
end
