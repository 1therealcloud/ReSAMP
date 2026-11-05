.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPedType10GetPedFlagEi:near
extern _ZNK13CAcquaintance16GetAcquaintancesEi:near
public sub_601c90
.text segment byte public use32 'CODE'
sub_601c90:
mov ecx, dword ptr [ecx]
push esi
push 0
add ecx, 04E0h
call near ptr _ZNK13CAcquaintance16GetAcquaintancesEi
mov esi, eax
mov eax, dword ptr [esp + 8]
mov eax, dword ptr [eax + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
db 085h,0C6h ; test esi, eax
setne al
pop esi
ret 4
db 090h,090h
.text ends
end
