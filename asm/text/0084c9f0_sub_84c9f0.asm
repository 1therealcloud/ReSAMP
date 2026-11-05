.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f358:byte
extern unk_b61ce4:byte
public sub_84c9f0
.text segment byte public use32 'CODE'
sub_84c9f0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85f358]
fstp dword ptr ds:[unk_b61ce4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
