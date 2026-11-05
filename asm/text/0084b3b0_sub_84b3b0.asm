.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85a598:byte
extern unk_a9ad80:byte
public sub_84b3b0
.text segment byte public use32 'CODE'
sub_84b3b0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85a598]
fstp dword ptr ds:[unk_a9ad80]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
