.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping17ms_priceModifiersE:byte
extern _ZN9CShopping20ms_numPriceModifiersE:byte
extern unk_a98654:byte
public _ZN9CShopping19RemovePriceModifierEj
public loc_49ace0
public loc_49acee
public loc_49ad19
.text segment byte public use32 'CODE'
_ZN9CShopping19RemovePriceModifierEj:
mov ecx, dword ptr ds:[_ZN9CShopping20ms_numPriceModifiersE]
xor eax, eax
test ecx, ecx
jle short loc_49acee
mov edx, dword ptr [esp + 4]
loc_49ace0:
cmp edx, dword ptr [eax*8 + _ZN9CShopping17ms_priceModifiersE]
je short loc_49acee
inc eax
cmp eax, ecx
jl short loc_49ace0
loc_49acee:
cmp eax, ecx
je short loc_49ad19
dec ecx
test ecx, ecx
mov dword ptr ds:[_ZN9CShopping20ms_numPriceModifiersE], ecx
jle short loc_49ad19
mov edx, dword ptr [ecx*8 + _ZN9CShopping17ms_priceModifiersE]
mov dword ptr [eax*8 + _ZN9CShopping17ms_priceModifiersE], edx
mov ecx, dword ptr [ecx*8 + unk_a98654]
mov dword ptr [eax*8 + unk_a98654], ecx
loc_49ad19:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
