.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f098:byte
extern unk_b612ac:byte
public sub_84c390
.text segment byte public use32 'CODE'
sub_84c390:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85f098]
fstp dword ptr ds:[unk_b612ac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
