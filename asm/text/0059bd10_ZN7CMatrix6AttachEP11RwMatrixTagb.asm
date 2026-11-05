.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
public _ZN7CMatrix6AttachEP11RwMatrixTagb
public loc_59bd2a
.text segment byte public use32 'CODE'
_ZN7CMatrix6AttachEP11RwMatrixTagb:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 040h]
test eax, eax
je short loc_59bd2a
mov ecx, dword ptr [esi + 044h]
test ecx, ecx
je short loc_59bd2a
push eax
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
add esp, 4
loc_59bd2a:
mov eax, dword ptr [esp + 8]
movzx ecx, byte ptr [esp + 0Ch]
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 044h], ecx
mov edx, dword ptr [eax]
mov dword ptr [esi], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esi + 4], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esi + 8], edx
mov ecx, dword ptr [eax + 010h]
mov dword ptr [esi + 010h], ecx
mov edx, dword ptr [eax + 014h]
mov dword ptr [esi + 014h], edx
mov ecx, dword ptr [eax + 018h]
mov dword ptr [esi + 018h], ecx
mov edx, dword ptr [eax + 020h]
mov dword ptr [esi + 020h], edx
mov ecx, dword ptr [eax + 024h]
mov dword ptr [esi + 024h], ecx
mov edx, dword ptr [eax + 028h]
mov dword ptr [esi + 028h], edx
mov ecx, dword ptr [eax + 030h]
mov dword ptr [esi + 030h], ecx
mov edx, dword ptr [eax + 034h]
mov dword ptr [esi + 034h], edx
mov eax, dword ptr [eax + 038h]
mov dword ptr [esi + 038h], eax
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
