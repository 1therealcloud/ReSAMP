.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CRealTimeShadowC2Ev
.text segment byte public use32 'CODE'
_ZN15CRealTimeShadowC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 024h], 0FFFFFFFFh
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 01Ch], ecx
mov byte ptr [eax + 010h], cl
mov byte ptr [eax + 020h], cl
mov byte ptr [eax + 4], cl
mov byte ptr [eax + 5], cl
ret
db 090h,090h,090h,090h
.text ends
end
