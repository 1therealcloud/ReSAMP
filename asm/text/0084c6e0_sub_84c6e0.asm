.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f1d4:byte
extern unk_b61390:byte
public sub_84c6e0
.text segment byte public use32 'CODE'
sub_84c6e0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85f1d4]
fstp dword ptr ds:[unk_b61390]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
