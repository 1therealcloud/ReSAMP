.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f398:byte
extern unk_b62c74:byte
public sub_84cb70
.text segment byte public use32 'CODE'
sub_84cb70:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85f398]
fstp dword ptr ds:[unk_b62c74]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
