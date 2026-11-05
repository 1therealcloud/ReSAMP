.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6F5E90
public loc_6f5ea0
public loc_6f5eac
.text segment byte public use32 'CODE'
_sub_6F5E90:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 05D0h]
test ecx, ecx
je short loc_6f5eac
mov edi, edi
loc_6f5ea0:
mov eax, ecx
mov ecx, dword ptr [eax + 05D0h]
test ecx, ecx
jne short loc_6f5ea0
loc_6f5eac:
ret
db 090h,090h,090h
.text ends
end
