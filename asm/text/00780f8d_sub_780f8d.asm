.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_780e74:near
extern unk_87addc:byte
public sub_780f8d
public loc_780f9d
public loc_780fbc
public loc_780fbe
public loc_780fc9
public loc_780fe7
public loc_780feb
public loc_780fed
.text segment byte public use32 'CODE'
sub_780f8d:
push ebx
mov ebx, dword ptr [esp + 0Ch]
test ebx, ebx
jne short loc_780f9d
mov eax, 08876086Ch
jmp short loc_780fed
loc_780f9d:
push esi
push edi
push 010h
call near ptr _Znwj
pop ecx
mov ecx, eax
test ecx, ecx
je short loc_780fbc
call near ptr sub_780e74
mov dword ptr [ecx], offset unk_87addc
mov esi, ecx
jmp short loc_780fbe
loc_780fbc:
xor esi, esi
loc_780fbe:
test esi, esi
jne short loc_780fc9
mov eax, 08007000Eh
jmp short loc_780feb
loc_780fc9:
push dword ptr [esp + 010h]
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 018h]
mov edi, eax
test edi, edi
jge short loc_780fe7
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax + 014h]
mov eax, edi
jmp short loc_780feb
loc_780fe7:
mov dword ptr [ebx], esi
xor eax, eax
loc_780feb:
pop edi
pop esi
loc_780fed:
pop ebx
ret 8
.text ends
end
