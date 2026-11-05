.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4B8C20
public loc_4b8c38
.text segment byte public use32 'CODE'
_sub_4B8C20:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je short loc_4b8c38
mov edx, dword ptr [ecx + 8]
test edx, edx
jne short loc_4b8c38
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 0Ch], 0
loc_4b8c38:
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
