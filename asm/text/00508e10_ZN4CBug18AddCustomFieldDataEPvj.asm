.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CBug10AppendDataEPvj:near
extern _ZdlPv:near
extern _Znwj:near
public _ZN4CBug18AddCustomFieldDataEPvj
.text segment byte public use32 'CODE'
_ZN4CBug18AddCustomFieldDataEPvj:
push ecx
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
push edi
lea ebp, [esi + 4]
push ebp
mov dword ptr [esp + 014h], ecx
call near ptr _Znwj
mov ebx, eax
mov ecx, esi
mov eax, ecx
shr ecx, 2
mov dword ptr [ebx], esi
mov esi, dword ptr [esp + 01Ch]
lea edi, [ebx + 4]
rep movsd
add esp, 4
mov ecx, eax
and ecx, 3
push ebp
rep movsb
mov ecx, dword ptr [esp + 014h]
push ebx
call near ptr _ZN4CBug10AppendDataEPvj
push ebx
call near ptr _ZdlPv
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 8
.text ends
end
