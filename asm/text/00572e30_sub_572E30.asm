.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7314c:byte
extern unk_b733bc:byte
public _sub_572E30
public loc_572e4a
.text segment byte public use32 'CODE'
_sub_572E30:
cmp word ptr ds:[unk_b733bc], 0
je short loc_572e4a
cmp word ptr ds:[unk_b7314c], 0
jne short loc_572e4a
mov eax, 1
ret
loc_572e4a:
xor eax, eax
ret
db 090h,090h,090h
.text ends
end
