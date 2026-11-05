.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CGangInfoC2Ev
.text segment byte public use32 'CODE'
_ZN9CGangInfoC2Ev:
mov eax, ecx
xor ecx, ecx
mov byte ptr [eax], 0FFh
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
