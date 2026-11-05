.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7314a:byte
extern unk_b733ba:byte
public _sub_572E10
public loc_572e2a
.text segment byte public use32 'CODE'
_sub_572E10:
cmp word ptr ds:[unk_b733ba], 0
je short loc_572e2a
cmp word ptr ds:[unk_b7314a], 0
jne short loc_572e2a
mov eax, 1
ret
loc_572e2a:
xor eax, eax
ret
db 090h,090h,090h
.text ends
end
