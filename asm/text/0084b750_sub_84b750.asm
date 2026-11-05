.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85aaa0:byte
extern unk_a9af58:byte
public sub_84b750
.text segment byte public use32 'CODE'
sub_84b750:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85aaa0]
fstp dword ptr ds:[unk_a9af58]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
