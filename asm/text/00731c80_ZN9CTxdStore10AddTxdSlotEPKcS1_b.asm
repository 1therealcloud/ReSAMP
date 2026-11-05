.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CTexDictionary__allocate:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
public _ZN9CTxdStore10AddTxdSlotEPKcS1_b
.text segment byte public use32 'CODE'
_ZN9CTxdStore10AddTxdSlotEPKcS1_b:
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
push esi
call near ptr _CPool_CTexDictionary__allocate
mov esi, eax
mov eax, dword ptr [esp + 8]
push eax
mov dword ptr [esi], 0
mov word ptr [esi + 4], 0
mov word ptr [esi + 6], 0FFFFh
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov dword ptr [esi + 8], eax
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
sub esi, dword ptr [ecx]
mov eax, 02AAAAAABh
imul esi
mov eax, edx
sar eax, 1
mov edx, eax
add esp, 4
shr edx, 01Fh
add eax, edx
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
