.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85aac0:byte
extern unk_a9af8c:byte
public sub_84b8d0
.text segment byte public use32 'CODE'
sub_84b8d0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85aac0]
fstp dword ptr ds:[unk_a9af8c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
