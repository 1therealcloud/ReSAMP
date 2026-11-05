.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPedType10GetPedFlagEi:near
extern _ZNK13CAcquaintance16GetAcquaintancesEi:near
public sub_601c30
public loc_601c78
.text segment byte public use32 'CODE'
sub_601c30:
push esi
mov esi, ecx
mov ecx, dword ptr [esi]
push edi
push 3
add ecx, 04E0h
call near ptr _ZNK13CAcquaintance16GetAcquaintancesEi
mov ecx, dword ptr [esi]
push 4
add ecx, 04E0h
mov edi, eax
call near ptr _ZNK13CAcquaintance16GetAcquaintancesEi
mov esi, eax
mov eax, dword ptr [esp + 0Ch]
mov eax, dword ptr [eax + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
db 085h,0C7h ; test edi, eax
jne short loc_601c78
db 085h,0C6h ; test esi, eax
jne short loc_601c78
pop edi
xor eax, eax
pop esi
ret 4
loc_601c78:
pop edi
mov eax, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
