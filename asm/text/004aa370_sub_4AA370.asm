.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4AA370
public loc_4aa384
.text segment byte public use32 'CODE'
_sub_4AA370:
mov al, byte ptr [ecx + 050h]
cmp al, 1
je short loc_4aa384
cmp al, 2
sete al
dec al
and eax, 2
mov byte ptr [ecx + 050h], al
loc_4aa384:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
