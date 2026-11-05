.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4abca0
public loc_4abcb4
.text segment byte public use32 'CODE'
sub_4abca0:
mov al, byte ptr [ecx + 040h]
test al, al
je short loc_4abcb4
mov al, byte ptr [ecx + 0Ch]
test al, al
je short loc_4abcb4
mov eax, 1
ret
loc_4abcb4:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
