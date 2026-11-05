.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskComplexPartnerC2EPcP4CPedhfhi7CVector:near
extern _ZTV24CTaskComplexPartnerShove:byte
public _ZN24CTaskComplexPartnerShoveC2EPcP4CPedhfi7CVector
.text segment byte public use32 'CODE'
_ZN24CTaskComplexPartnerShoveC2EPcP4CPedhfi7CVector:
mov edx, dword ptr [esp + 01Ch]
push ebx
mov ebx, dword ptr [esp + 018h]
push esi
sub esp, 0Ch
mov eax, esp
mov esi, ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 034h]
push ebx
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 028h]
push 0
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 024h]
push edx
mov edx, dword ptr [esp + 024h]
push eax
push ecx
push edx
mov ecx, esi
call near ptr _ZN19CTaskComplexPartnerC2EPcP4CPedhfhi7CVector
mov byte ptr [esi + 05Bh], bl
mov dword ptr [esi], offset _ZTV24CTaskComplexPartnerShove
mov dword ptr [esi + 034h], 04B9h
mov eax, esi
pop esi
pop ebx
ret 020h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
