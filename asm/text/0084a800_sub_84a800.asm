.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859d98:byte
extern unk_a9514c:byte
public sub_84a800
.text segment byte public use32 'CODE'
sub_84a800:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_859d98]
fstp dword ptr ds:[unk_a9514c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
