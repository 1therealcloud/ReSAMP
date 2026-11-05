.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_609EF0
public loc_609f03
.text segment byte public use32 'CODE'
_sub_609EF0:
mov eax, dword ptr [ecx + 0480h]
test eax, eax
je short loc_609f03
mov eax, dword ptr [eax]
mov dword ptr [eax], 0
ret
loc_609f03:
xor eax, eax
mov dword ptr [eax], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
