.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872180:byte
extern unk_c279b8:byte
public sub_854010
.text segment byte public use32 'CODE'
sub_854010:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872180]
fstp dword ptr ds:[unk_c279b8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
