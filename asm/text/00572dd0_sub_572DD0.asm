.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b73146:byte
extern unk_b733b6:byte
public _sub_572DD0
public loc_572dea
.text segment byte public use32 'CODE'
_sub_572DD0:
cmp word ptr ds:[unk_b733b6], 0
je short loc_572dea
cmp word ptr ds:[unk_b73146], 0
jne short loc_572dea
mov eax, 1
ret
loc_572dea:
xor eax, eax
ret
db 090h,090h,090h
.text ends
end
