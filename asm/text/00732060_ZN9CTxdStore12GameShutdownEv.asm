.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _ZN9CTxdStore13RemoveTxdSlotEi:near
public _ZN9CTxdStore12GameShutdownEv
public loc_732070
public loc_732098
.text segment byte public use32 'CODE'
_ZN9CTxdStore12GameShutdownEv:
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
push esi
push edi
xor edi, edi
xor esi, esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_732070:
mov eax, dword ptr [ecx + 4]
cmp byte ptr [edi + eax*1], 0
js short loc_732098
mov edx, dword ptr [ecx]
lea eax, [esi + edx*1]
test eax, eax
je short loc_732098
cmp word ptr [eax + 4], 0
jne short loc_732098
push edi
call near ptr _ZN9CTxdStore13RemoveTxdSlotEi
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
add esp, 4
loc_732098:
add esi, 0Ch
inc edi
cmp esi, 0EA60h
jl short loc_732070
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
