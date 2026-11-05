.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public cBuoyancy__ctor
.text segment byte public use32 'CODE'
cBuoyancy__ctor:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 04Ch], ecx
mov dword ptr [eax + 050h], ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
