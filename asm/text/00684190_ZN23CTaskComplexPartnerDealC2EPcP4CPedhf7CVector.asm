.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskComplexPartnerC2EPcP4CPedhfhi7CVector:near
extern __vt__CTask_870754:byte
extern aGangs:byte
extern unk_86f930:byte
public _ZN23CTaskComplexPartnerDealC2EPcP4CPedhf7CVector
.text segment byte public use32 'CODE'
_ZN23CTaskComplexPartnerDealC2EPcP4CPedhf7CVector:
mov edx, dword ptr [esp + 018h]
push esi
sub esp, 0Ch
mov eax, esp
mov esi, ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 02Ch]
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
mov dword ptr [esi], offset __vt__CTask_870754
mov dword ptr [esi + 034h], 04B2h
mov ecx, dword ptr ds:[aGangs]
lea eax, [esi + 05Eh]
mov dword ptr [eax], ecx
mov dx, word ptr ds:[unk_86f930]
mov word ptr [eax + 4], dx
mov eax, esi
pop esi
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
