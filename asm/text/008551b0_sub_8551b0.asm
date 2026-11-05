.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872998:byte
extern unk_c79a90:byte
public sub_8551b0
.text segment byte public use32 'CODE'
sub_8551b0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872998]
fstp dword ptr ds:[unk_c79a90]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
