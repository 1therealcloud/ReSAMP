.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8665b8:byte
extern unk_ba82e8:byte
public sub_84ef40
.text segment byte public use32 'CODE'
sub_84ef40:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_8665b8]
fstp dword ptr ds:[unk_ba82e8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
