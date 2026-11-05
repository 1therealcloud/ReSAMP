.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
public _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
.text segment byte public use32 'CODE'
_ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:
mov edx, dword ptr [ecx]
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [ecx + 010h]
mov dword ptr [eax + 010h], edx
mov edx, dword ptr [ecx + 014h]
mov dword ptr [eax + 014h], edx
mov edx, dword ptr [ecx + 018h]
mov dword ptr [eax + 018h], edx
mov edx, dword ptr [ecx + 020h]
mov dword ptr [eax + 020h], edx
mov edx, dword ptr [ecx + 024h]
mov dword ptr [eax + 024h], edx
mov edx, dword ptr [ecx + 028h]
mov dword ptr [eax + 028h], edx
mov edx, dword ptr [ecx + 030h]
mov dword ptr [eax + 030h], edx
mov edx, dword ptr [ecx + 034h]
mov dword ptr [eax + 034h], edx
mov ecx, dword ptr [ecx + 038h]
push eax
mov dword ptr [eax + 038h], ecx
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
