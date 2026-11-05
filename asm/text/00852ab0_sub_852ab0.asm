.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870650:byte
extern unk_c19638:byte
public sub_852ab0
.text segment byte public use32 'CODE'
sub_852ab0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_870650]
fstp dword ptr ds:[unk_c19638]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
