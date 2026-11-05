.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
public sub_780c23
public loc_780c44
public loc_780c71
public loc_780c73
.text segment byte public use32 'CODE'
sub_780c23:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, ecx
cmp eax, dword ptr [ebx + 8]
push ebp
jbe short loc_780c71
push eax
call near ptr _Znwj
mov ebp, eax
test ebp, ebp
pop ecx
jne short loc_780c44
mov eax, 08007000Eh
jmp short loc_780c73
loc_780c44:
mov ecx, dword ptr [ebx + 8]
push esi
mov esi, dword ptr [ebx + 0Ch]
mov eax, ecx
push edi
shr ecx, 2
mov edi, ebp
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
push dword ptr [ebx + 0Ch]
call near ptr _ZdlPv
mov eax, dword ptr [esp + 018h]
pop ecx
pop edi
mov dword ptr [ebx + 0Ch], ebp
mov dword ptr [ebx + 8], eax
pop esi
loc_780c71:
xor eax, eax
loc_780c73:
pop ebp
pop ebx
ret 4
.text ends
end
