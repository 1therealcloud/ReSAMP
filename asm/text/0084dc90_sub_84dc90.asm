.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8639a0:byte
extern unk_b71830:byte
public sub_84dc90
.text segment byte public use32 'CODE'
sub_84dc90:
fld dword ptr ds:[unk_8639a0]
fmul dword ptr ds:[unk_8639a0]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b71830]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
