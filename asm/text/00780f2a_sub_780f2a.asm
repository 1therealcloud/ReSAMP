.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_780ef8:near
public sub_780f2a
public loc_780f3a
public loc_780f53
public loc_780f55
public loc_780f60
public loc_780f7e
public loc_780f82
public loc_780f84
.text segment byte public use32 'CODE'
sub_780f2a:
push ebx
mov ebx, dword ptr [esp + 0Ch]
test ebx, ebx
jne short loc_780f3a
mov eax, 08876086Ch
jmp short loc_780f84
loc_780f3a:
push esi
push edi
push 018h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_780f53
mov ecx, eax
call near ptr sub_780ef8
mov esi, eax
jmp short loc_780f55
loc_780f53:
xor esi, esi
loc_780f55:
test esi, esi
jne short loc_780f60
mov eax, 08007000Eh
jmp short loc_780f82
loc_780f60:
push dword ptr [esp + 010h]
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 018h]
mov edi, eax
test edi, edi
jge short loc_780f7e
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax + 014h]
mov eax, edi
jmp short loc_780f82
loc_780f7e:
mov dword ptr [ebx], esi
xor eax, eax
loc_780f82:
pop edi
pop esi
loc_780f84:
pop ebx
ret 8
.text ends
end
