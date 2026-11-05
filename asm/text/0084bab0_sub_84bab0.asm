.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85b894:byte
extern unk_a9b09c:byte
public sub_84bab0
.text segment byte public use32 'CODE'
sub_84bab0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85b894]
fstp dword ptr ds:[unk_a9b09c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
