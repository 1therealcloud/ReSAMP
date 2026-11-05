.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping12ms_numPricesE:byte
extern _ZN9CTheZones11m_CurrLevelE:byte
extern __ftol2:near
extern _itemPriceMultiplyerByTown:byte
extern unk_a986f0:byte
extern unk_a986f4:byte
public _getShoppingItemPrice
public loc_49ad66
public loc_49ad72
public loc_49ad75
.text segment byte public use32 'CODE'
_getShoppingItemPrice:
mov edx, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
push esi
xor eax, eax
test edx, edx
jle short loc_49ad72
mov esi, dword ptr [esp + 8]
mov ecx, offset unk_a986f0
loc_49ad66:
cmp dword ptr [ecx], esi
je short loc_49ad75
inc eax
add ecx, 018h
cmp eax, edx
jl short loc_49ad66
loc_49ad72:
or eax, 0FFFFFFFFh
loc_49ad75:
mov ecx, dword ptr ds:[_ZN9CTheZones11m_CurrLevelE]
lea eax, [eax + eax*2]
fild dword ptr [eax*8 + unk_a986f4]
pop esi
fmul dword ptr [ecx*4 + _itemPriceMultiplyerByTown]
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
