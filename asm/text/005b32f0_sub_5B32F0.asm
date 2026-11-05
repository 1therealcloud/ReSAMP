.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B32F0
public loc_5b32ff
.text segment byte public use32 'CODE'
_sub_5B32F0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5b32ff
or byte ptr [ecx + 013h], 1
ret 4
loc_5b32ff:
and byte ptr [ecx + 013h], 0FEh
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
