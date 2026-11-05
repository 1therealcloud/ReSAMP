.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_41B180
public loc_41b18f
.text segment byte public use32 'CODE'
_sub_41B180:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_41b18f
or byte ptr [ecx + 013h], 8
ret 4
loc_41b18f:
and byte ptr [ecx + 013h], 0F7h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
