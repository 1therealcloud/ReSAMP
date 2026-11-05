.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859ad4:byte
extern unk_977ba4:byte
public sub_84a0c0
.text segment byte public use32 'CODE'
sub_84a0c0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_859ad4]
fstp dword ptr ds:[unk_977ba4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
