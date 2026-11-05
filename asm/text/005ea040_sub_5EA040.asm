.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EA040
public loc_5ea050
.text segment byte public use32 'CODE'
_sub_5EA040:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5ea050
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
loc_5ea050:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
