.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_424110
public loc_424123
.text segment byte public use32 'CODE'
_sub_424110:
mov eax, dword ptr [esp + 4]
sub eax, 01C6h
je short loc_424123
sub eax, 01Eh
je short loc_424123
xor al, al
ret
loc_424123:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
