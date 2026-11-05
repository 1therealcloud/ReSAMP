.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_699EE0
public loc_699ef1
.text segment byte public use32 'CODE'
_sub_699EE0:
mov eax, dword ptr [ecx]
cmp eax, 01Eh
jge short loc_699ef1
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + eax*4 + 4], edx
inc dword ptr [ecx]
loc_699ef1:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
