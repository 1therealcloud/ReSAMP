.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskComplexPartnerC2EPcP4CPedhfhi7CVector:near
extern __vt__CTask_8707C4:byte
public CTask_8707C4__constructor
public loc_6842ef
public loc_684300
.text segment byte public use32 'CODE'
CTask_8707C4__constructor:
mov edx, dword ptr [esp + 024h]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
sub esp, 0Ch
mov eax, esp
mov esi, ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 028h]
push edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 024h]
push 0
push eax
push ecx
push edx
push edi
mov ecx, esi
call near ptr _ZN19CTaskComplexPartnerC2EPcP4CPedhfhi7CVector
mov al, byte ptr [esp + 020h]
test al, al
mov dword ptr [esi], offset __vt__CTask_8707C4
mov dword ptr [esi + 034h], 04B4h
mov byte ptr [esi + 076h], 0
mov byte ptr [esi + 074h], al
je short loc_6842ef
mov byte ptr [esi + 05Bh], 4
loc_6842ef:
mov al, byte ptr [esp + 024h]
lea edx, [esi + 014h]
mov byte ptr [esi + 075h], al
mov eax, edi
sub edx, edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_684300:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_684300
pop edi
mov eax, esi
pop esi
ret 028h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
