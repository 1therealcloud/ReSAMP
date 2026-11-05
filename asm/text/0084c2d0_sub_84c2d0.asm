.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f08c:byte
extern unk_b61294:byte
public sub_84c2d0
.text segment byte public use32 'CODE'
sub_84c2d0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85f08c]
fstp dword ptr ds:[unk_b61294]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
