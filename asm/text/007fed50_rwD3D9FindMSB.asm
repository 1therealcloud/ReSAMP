.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwD3D9FindMSB
public loc_7fed5b
public loc_7fed60
.text segment byte public use32 'CODE'
__rwD3D9FindMSB:
mov ecx, dword ptr [esp + 4]
or eax, 0FFFFFFFFh
test ecx, ecx
je short loc_7fed60
loc_7fed5b:
inc eax
sar ecx, 1
jne short loc_7fed5b
loc_7fed60:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
