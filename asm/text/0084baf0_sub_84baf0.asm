.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85b894:byte
extern unk_a9b0a4:byte
public sub_84baf0
.text segment byte public use32 'CODE'
sub_84baf0:
fld dword ptr ds:[unk_85b894]
fmul dword ptr ds:[unk_85b894]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a9b0a4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
