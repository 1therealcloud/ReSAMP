.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4C4A10
public loc_4c4a1f
.text segment byte public use32 'CODE'
_sub_4C4A10:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_4c4a1f
or byte ptr [ecx + 012h], 080h
ret 4
loc_4c4a1f:
and byte ptr [ecx + 012h], 07Fh
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
