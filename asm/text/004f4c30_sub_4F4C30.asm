.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4F4C30
.text segment byte public use32 'CODE'
_sub_4F4C30:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], 0FFFFFFFFh
mov dword ptr [eax + 4], 0FFFFFFFFh
mov byte ptr [eax + 8], cl
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
mov word ptr [eax + 020h], cx
mov word ptr [eax + 022h], cx
mov dword ptr [eax + 024h], ecx
mov dword ptr [eax + 02Ch], ecx
mov dword ptr [eax + 030h], ecx
mov dword ptr [eax + 034h], ecx
mov byte ptr [eax + 038h], cl
mov byte ptr [eax + 039h], cl
mov dword ptr [eax + 03Ch], ecx
mov dword ptr [eax + 040h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
