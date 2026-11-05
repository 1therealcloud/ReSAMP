.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858b84:byte
extern unk_965540:byte
public sub_849170
.text segment byte public use32 'CODE'
sub_849170:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_858b84]
fstp dword ptr ds:[unk_965540]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
