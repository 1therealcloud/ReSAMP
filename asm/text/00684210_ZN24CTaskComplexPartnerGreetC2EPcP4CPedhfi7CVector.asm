.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskComplexPartnerC2EPcP4CPedhfhi7CVector:near
extern __vt__CTask_87078C:byte
extern aGangs:byte
extern unk_86f930:byte
public _ZN24CTaskComplexPartnerGreetC2EPcP4CPedhfi7CVector
.text segment byte public use32 'CODE'
_ZN24CTaskComplexPartnerGreetC2EPcP4CPedhfi7CVector:
mov edx, dword ptr [esp + 01Ch]
push esi
sub esp, 0Ch
mov eax, esp
mov esi, ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 030h]
push 1
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 024h]
push 1
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
push edx
mov edx, dword ptr [esp + 020h]
push eax
push ecx
push edx
mov ecx, esi
call near ptr _ZN19CTaskComplexPartnerC2EPcP4CPedhfhi7CVector
mov eax, dword ptr [esp + 018h]
mov dword ptr [esi + 074h], eax
mov dword ptr [esi], offset __vt__CTask_87078C
mov dword ptr [esi + 034h], 04B3h
mov edx, dword ptr ds:[aGangs]
lea ecx, [esi + 05Eh]
mov dword ptr [ecx], edx
mov ax, word ptr ds:[unk_86f930]
mov word ptr [ecx + 4], ax
mov eax, esi
pop esi
ret 020h
db 090h,090h,090h,090h,090h,090h
.text ends
end
