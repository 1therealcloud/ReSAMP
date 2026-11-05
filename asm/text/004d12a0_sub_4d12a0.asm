.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4d0f40:near
public sub_4d12a0
public loc_4d12ac
.text segment byte public use32 'CODE'
sub_4d12a0:
cmp word ptr [ecx + 6], 0
je short loc_4d12ac
jmp near ptr sub_4d0f40
loc_4d12ac:
ret 4
db 090h
.text ends
end
