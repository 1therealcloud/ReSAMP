.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_452FA0
public loc_452fba
.text segment byte public use32 'CODE'
_sub_452FA0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_452fba
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], eax
loc_452fba:
ret
db 090h,090h,090h,090h,090h
.text ends
end
