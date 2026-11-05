.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859cf4:byte
extern unk_a90838:byte
public sub_84a680
.text segment byte public use32 'CODE'
sub_84a680:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_859cf4]
fstp dword ptr ds:[unk_a90838]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
