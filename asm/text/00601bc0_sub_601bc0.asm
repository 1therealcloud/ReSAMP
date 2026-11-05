.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPedType10GetPedFlagEi:near
extern _ZNK13CAcquaintance16GetAcquaintancesEi:near
public sub_601bc0
public loc_601c1e
.text segment byte public use32 'CODE'
sub_601bc0:
push ebx
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi]
push edi
push 0
add ecx, 04E0h
call near ptr _ZNK13CAcquaintance16GetAcquaintancesEi
mov ecx, dword ptr [esi]
push 1
add ecx, 04E0h
mov ebx, eax
call near ptr _ZNK13CAcquaintance16GetAcquaintancesEi
mov edi, dword ptr [esp + 014h]
mov ebp, eax
mov eax, dword ptr [edi + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx + 0598h]
mov ecx, dword ptr [edi + 0598h]
add esp, 4
cmp edx, ecx
je short loc_601c1e
db 085h,0C3h ; test ebx, eax
jne short loc_601c1e
db 085h,0C5h ; test ebp, eax
jne short loc_601c1e
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret 4
loc_601c1e:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
