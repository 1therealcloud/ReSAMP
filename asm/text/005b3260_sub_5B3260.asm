.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B3260
public loc_5b326f
.text segment byte public use32 'CODE'
_sub_5B3260:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5b326f
or byte ptr [ecx + 012h], 4
ret 4
loc_5b326f:
and byte ptr [ecx + 012h], 0FBh
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
