.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859c0c:byte
extern unk_97f650:byte
public sub_84a3e0
.text segment byte public use32 'CODE'
sub_84a3e0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_859c0c]
fstp dword ptr ds:[unk_97f650]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
