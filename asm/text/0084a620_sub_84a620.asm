.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859c7c:byte
extern unk_a4359c:byte
public sub_84a620
.text segment byte public use32 'CODE'
sub_84a620:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859c7c]
fstp dword ptr ds:[unk_a4359c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
