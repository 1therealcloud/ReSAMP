.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CMatrixLinkListC2Ev
.text segment byte public use32 'CODE'
_ZN15CMatrixLinkListC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 040h], ecx
mov dword ptr [eax + 044h], ecx
mov dword ptr [eax + 094h], ecx
mov dword ptr [eax + 098h], ecx
mov dword ptr [eax + 0E8h], ecx
mov dword ptr [eax + 0ECh], ecx
mov dword ptr [eax + 013Ch], ecx
mov dword ptr [eax + 0140h], ecx
mov dword ptr [eax + 0190h], ecx
mov dword ptr [eax + 0194h], ecx
mov dword ptr [eax + 01E4h], ecx
mov dword ptr [eax + 01E8h], ecx
mov dword ptr [eax + 01F8h], ecx
ret
db 090h,090h,090h
.text ends
end
