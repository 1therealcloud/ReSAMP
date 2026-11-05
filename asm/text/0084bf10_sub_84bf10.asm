.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85c6e4:byte
extern unk_b4ea14:byte
public sub_84bf10
.text segment byte public use32 'CODE'
sub_84bf10:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85c6e4]
fstp dword ptr ds:[unk_b4ea14]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
