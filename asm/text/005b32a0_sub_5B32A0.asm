.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B32A0
public loc_5b32af
.text segment byte public use32 'CODE'
_sub_5B32A0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5b32af
or byte ptr [ecx + 012h], 010h
ret 4
loc_5b32af:
and byte ptr [ecx + 012h], 0EFh
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
