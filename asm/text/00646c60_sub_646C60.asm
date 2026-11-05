.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_646C60
public loc_646c80
.text segment byte public use32 'CODE'
_sub_646C60:
mov eax, dword ptr [esp + 4]
cmp eax, 0Bh
je short loc_646c80
cmp eax, 9
je short loc_646c80
cmp eax, 0Ah
je short loc_646c80
cmp eax, 8
je short loc_646c80
cmp eax, 012h
je short loc_646c80
xor eax, eax
ret
loc_646c80:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
