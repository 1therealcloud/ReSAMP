.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B3280
public loc_5b328f
.text segment byte public use32 'CODE'
_sub_5B3280:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5b328f
or byte ptr [ecx + 012h], 8
ret 4
loc_5b328f:
and byte ptr [ecx + 012h], 0F7h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
