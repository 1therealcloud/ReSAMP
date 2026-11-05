.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_542240
public loc_542256
.text segment byte public use32 'CODE'
_sub_542240:
mov al, byte ptr [ecx + 0Eh]
cmp al, 1
je short loc_542256
cmp al, 2
je short loc_542256
cmp al, 3
je short loc_542256
cmp al, 5
je short loc_542256
xor eax, eax
ret
loc_542256:
mov eax, 1
ret
db 090h,090h,090h,090h
.text ends
end
