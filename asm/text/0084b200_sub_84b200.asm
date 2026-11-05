.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85a4d8:byte
extern unk_a9a7f8:byte
public sub_84b200
.text segment byte public use32 'CODE'
sub_84b200:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85a4d8]
fstp dword ptr ds:[unk_a9a7f8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
