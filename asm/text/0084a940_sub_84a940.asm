.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859e7c:byte
extern unk_a95174:byte
public sub_84a940
.text segment byte public use32 'CODE'
sub_84a940:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859e7c]
fstp dword ptr ds:[unk_a95174]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
