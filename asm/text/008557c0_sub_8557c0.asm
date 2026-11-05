.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872b14:byte
extern unk_c88710:byte
public sub_8557c0
.text segment byte public use32 'CODE'
sub_8557c0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872b14]
fstp dword ptr ds:[unk_c88710]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
