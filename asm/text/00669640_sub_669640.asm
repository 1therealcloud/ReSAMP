.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_669640
public loc_66964a
.text segment byte public use32 'CODE'
_sub_669640:
mov eax, dword ptr [ecx + 030h]
test eax, eax
je short loc_66964a
mov eax, dword ptr [eax]
ret
loc_66964a:
xor eax, eax
ret
db 090h,090h,090h
.text ends
end
