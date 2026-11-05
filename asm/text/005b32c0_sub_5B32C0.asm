.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B32C0
public loc_5b32cf
.text segment byte public use32 'CODE'
_sub_5B32C0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5b32cf
or byte ptr [ecx + 012h], 040h
ret 4
loc_5b32cf:
and byte ptr [ecx + 012h], 0BFh
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
