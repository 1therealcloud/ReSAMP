.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z:near
extern _ZdlPv:near
extern _Znwj:near
public sub_783df1
public loc_783e0a
public loc_783e0d
public loc_783e35
public loc_783e57
public loc_783e61
public loc_783e73
public loc_783e78
public loc_783e81
public loc_783e8a
public loc_783e9d
public loc_783e9e
.text segment byte public use32 'CODE'
sub_783df1:
push ebp
mov ebp, esp
push ecx
mov eax, dword ptr [ebp + 014h]
push esi
push edi
xor edi, edi
cmp dword ptr [eax + 4], 0Ch
mov dword ptr [ebp - 4], edi
jne short loc_783e0a
mov esi, dword ptr [eax + 020h]
jmp short loc_783e0d
loc_783e0a:
mov esi, dword ptr [ebp + 0Ch]
loc_783e0d:
cmp dword ptr [esi + 4], 1
jne near ptr loc_783e9e
push ebx
mov ebx, dword ptr [ebp + 0Ch]
shl ebx, 4
push ebx
call near ptr _Znwj
mov edi, eax
test edi, edi
pop ecx
mov dword ptr [ebp - 4], edi
jne short loc_783e35
mov edi, 08007000Eh
jmp short loc_783e9d
loc_783e35:
mov ecx, ebx
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
jbe short loc_783e8a
mov ecx, dword ptr [ebp - 4]
mov dword ptr [ebp + 0Ch], ecx
mov dword ptr [ebp + 014h], eax
loc_783e57:
mov edi, dword ptr [ebp + 010h]
test edi, edi
jbe short loc_783e81
mov ecx, dword ptr [ebp + 0Ch]
loc_783e61:
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax + 010h]
cmp edx, 3
jne short loc_783e73
fld qword ptr [eax + 018h]
fstp dword ptr [ecx]
jmp short loc_783e78
loc_783e73:
mov eax, dword ptr [eax + 018h]
mov dword ptr [ecx], eax
loc_783e78:
mov esi, dword ptr [esi + 0Ch]
add ecx, 4
dec edi
jne short loc_783e61
loc_783e81:
add dword ptr [ebp + 0Ch], 010h
dec dword ptr [ebp + 014h]
jne short loc_783e57
loc_783e8a:
push dword ptr [ebp + 018h]
mov ecx, dword ptr [ebp + 8]
push 6
push ebx
push dword ptr [ebp - 4]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
mov edi, eax
loc_783e9d:
pop ebx
loc_783e9e:
push dword ptr [ebp - 4]
call near ptr _ZdlPv
pop ecx
mov eax, edi
pop edi
pop esi
leave
ret 014h
.text ends
end
