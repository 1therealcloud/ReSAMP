.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859ef0:byte
extern unk_a951a8:byte
public sub_84aac0
.text segment byte public use32 'CODE'
sub_84aac0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859ef0]
fstp dword ptr ds:[unk_a951a8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
