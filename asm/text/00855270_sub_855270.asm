.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8729b8:byte
extern unk_c7c730:byte
public sub_855270
.text segment byte public use32 'CODE'
sub_855270:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_8729b8]
fstp dword ptr ds:[unk_c7c730]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
