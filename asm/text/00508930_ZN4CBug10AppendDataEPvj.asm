.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
public _ZN4CBug10AppendDataEPvj
.text segment byte public use32 'CODE'
_ZN4CBug10AppendDataEPvj:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 014h]
mov ebx, ecx
mov eax, dword ptr [ebx + 4]
add eax, esi
push edi
push eax
call near ptr _Znwj
mov ecx, dword ptr [ebx + 4]
add ecx, esi
mov edx, ecx
shr ecx, 2
mov ebp, eax
xor eax, eax
mov edi, ebp
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov ecx, dword ptr [ebx + 4]
mov esi, dword ptr [ebx]
mov eax, ecx
shr ecx, 2
mov edi, ebp
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 4]
mov ecx, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 018h]
mov edx, ecx
shr ecx, 2
add edi, ebp
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov eax, dword ptr [ebx]
push eax
call near ptr _ZdlPv
mov eax, dword ptr [ebx + 4]
mov ecx, dword ptr [esp + 020h]
add esp, 8
pop edi
pop esi
mov dword ptr [ebx], ebp
add eax, ecx
pop ebp
mov dword ptr [ebx + 4], eax
pop ebx
ret 8
db 090h,090h
.text ends
end
