.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85a568:byte
extern unk_a9a8a8:byte
public sub_84b2d0
.text segment byte public use32 'CODE'
sub_84b2d0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85a568]
fstp dword ptr ds:[unk_a9a8a8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
