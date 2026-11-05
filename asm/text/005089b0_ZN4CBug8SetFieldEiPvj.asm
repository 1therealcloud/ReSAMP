.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CBug10AppendDataEPvj:near
extern _ZdlPv:near
extern _Znwj:near
public _ZN4CBug8SetFieldEiPvj
.text segment byte public use32 'CODE'
_ZN4CBug8SetFieldEiPvj:
push ecx
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
push edi
lea ebp, [esi + 8]
push ebp
mov dword ptr [esp + 014h], ecx
call near ptr _Znwj
mov ebx, eax
mov eax, dword ptr [esp + 01Ch]
mov ecx, esi
mov edx, ecx
shr ecx, 2
mov dword ptr [ebx + 4], esi
mov esi, dword ptr [esp + 020h]
mov dword ptr [ebx], eax
lea edi, [ebx + 8]
rep movsd
add esp, 4
mov ecx, edx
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
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
