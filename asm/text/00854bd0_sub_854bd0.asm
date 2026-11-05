.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872834:byte
extern unk_c6aa88:byte
public sub_854bd0
.text segment byte public use32 'CODE'
sub_854bd0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872834]
fstp dword ptr ds:[unk_c6aa88]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
