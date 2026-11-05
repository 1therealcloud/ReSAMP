.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CShoppingItem__ItemsSaved:byte
extern _ZN9CShopping12ms_numPricesE:byte
extern _ZN9CShopping13ms_bHasBoughtE:byte
extern _ZN9CShopping18ms_numBuyableItemsE:byte
extern _ZN9CShopping20ms_numPriceModifiersE:byte
extern _ZN9CShopping7ms_keysE:byte
extern _ZN9CShopping9LoadStatsEv:near
public _ZN9CShopping4InitEv
.text segment byte public use32 'CODE'
_ZN9CShopping4InitEv:
push edi
xor eax, eax
mov ecx, 0230h
mov edi, offset _ZN9CShopping7ms_keysE
rep stosd
mov ecx, 08Ch
mov edi, offset _ZN9CShopping13ms_bHasBoughtE
rep stosd
mov dword ptr ds:[_ZN9CShopping12ms_numPricesE], eax
mov dword ptr ds:[_ZN9CShopping20ms_numPriceModifiersE], eax
mov dword ptr ds:[_ZN9CShopping18ms_numBuyableItemsE], eax
mov byte ptr ds:[CShoppingItem__ItemsSaved], al
pop edi
jmp near ptr _ZN9CShopping9LoadStatsEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
