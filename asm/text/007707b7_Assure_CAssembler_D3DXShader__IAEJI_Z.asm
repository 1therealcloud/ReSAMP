.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
public ?Assure@CAssembler@D3DXShader@@IAEJI@Z
public loc_7707d4
public loc_7707dd
public loc_7707e3
public loc_7707fe
public loc_77082e
public loc_770830
.text segment byte public use32 'CODE'
?Assure@CAssembler@D3DXShader@@IAEJI@Z:
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 05Ch]
mov ecx, dword ptr [esp + 8]
push ebp
mov ebp, dword ptr [ebx + 060h]
add eax, ecx
cmp eax, ebp
jbe short loc_77082e
test ebp, ebp
jne short loc_7707d4
mov ebp, 0100h
loc_7707d4:
cmp eax, ebp
jbe short loc_7707e3
mov eax, dword ptr [ebx + 05Ch]
add eax, ecx
loc_7707dd:
add ebp, ebp
cmp eax, ebp
ja short loc_7707dd
loc_7707e3:
mov eax, ebp
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [esp + 0Ch], eax
jne short loc_7707fe
mov eax, 08007000Eh
jmp short loc_770830
loc_7707fe:
mov ecx, dword ptr [ebx + 05Ch]
push esi
mov esi, dword ptr [ebx + 058h]
shl ecx, 2
push edi
mov edi, eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
push dword ptr [ebx + 058h]
call near ptr _ZdlPv
mov eax, dword ptr [esp + 018h]
pop ecx
pop edi
mov dword ptr [ebx + 058h], eax
mov dword ptr [ebx + 060h], ebp
pop esi
loc_77082e:
xor eax, eax
loc_770830:
pop ebp
pop ebx
ret 4
.text ends
end
