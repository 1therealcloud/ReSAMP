.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4A8ED0
public loc_4a8ef6
.text segment byte public use32 'CODE'
_sub_4A8ED0:
mov edx, dword ptr [ecx + 4]
test edx, edx
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 4], eax
mov dword ptr [eax], edx
mov dword ptr [eax + 4], 0
je short loc_4a8ef6
mov dword ptr [edx + 4], eax
mov eax, dword ptr [ecx + 8]
lea edx, [eax + 1]
mov dword ptr [ecx + 8], edx
ret 4
loc_4a8ef6:
mov dword ptr [ecx], eax
mov eax, dword ptr [ecx + 8]
lea edx, [eax + 1]
mov dword ptr [ecx + 8], edx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
