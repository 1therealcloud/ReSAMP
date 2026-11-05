.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_720F60
.text segment byte public use32 'CODE'
dummy_720F60:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 040h], ecx
mov dword ptr [eax + 044h], ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
