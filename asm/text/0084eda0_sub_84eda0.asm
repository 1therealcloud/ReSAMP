.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8651b0:byte
extern unk_ba6730:byte
public sub_84eda0
.text segment byte public use32 'CODE'
sub_84eda0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_8651b0]
fstp dword ptr ds:[unk_ba6730]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
