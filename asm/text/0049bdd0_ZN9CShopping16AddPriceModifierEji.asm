.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping12ms_numPricesE:byte
extern _ZN9CShopping17ms_priceModifiersE:byte
extern _ZN9CShopping20ms_numPriceModifiersE:byte
extern unk_a98654:byte
extern unk_a986f0:byte
extern unk_a986f4:byte
public _ZN9CShopping16AddPriceModifierEji
public loc_49bde6
public loc_49bdf6
public loc_49bdfd
public loc_49be16
public loc_49be27
public loc_49be36
public loc_49be45
.text segment byte public use32 'CODE'
_ZN9CShopping16AddPriceModifierEji:
mov ecx, dword ptr ds:[_ZN9CShopping20ms_numPriceModifiersE]
push esi
mov esi, dword ptr [esp + 8]
xor eax, eax
test ecx, ecx
push edi
mov edi, dword ptr [esp + 010h]
jle short loc_49bdfd
loc_49bde6:
cmp esi, dword ptr [eax*8 + _ZN9CShopping17ms_priceModifiersE]
je short loc_49bdf6
inc eax
cmp eax, ecx
jl short loc_49bde6
jmp short loc_49bdfd
loc_49bdf6:
mov dword ptr [eax*8 + unk_a98654], edi
loc_49bdfd:
cmp eax, ecx
jne short loc_49be16
mov dword ptr [ecx*8 + _ZN9CShopping17ms_priceModifiersE], esi
mov dword ptr [ecx*8 + unk_a98654], edi
inc ecx
mov dword ptr ds:[_ZN9CShopping20ms_numPriceModifiersE], ecx
loc_49be16:
mov edx, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
xor eax, eax
test edx, edx
jle short loc_49be45
mov ecx, offset unk_a986f0
loc_49be27:
cmp dword ptr [ecx], esi
je short loc_49be36
inc eax
add ecx, 018h
cmp eax, edx
jl short loc_49be27
pop edi
pop esi
ret
loc_49be36:
cmp eax, -1
je short loc_49be45
lea eax, [eax + eax*2]
mov dword ptr [eax*8 + unk_a986f4], edi
loc_49be45:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
