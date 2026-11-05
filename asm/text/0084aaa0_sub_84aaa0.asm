.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_a951a0:byte
extern unk_a951a4:byte
public sub_84aaa0
.text segment byte public use32 'CODE'
sub_84aaa0:
fld dword ptr ds:[unk_a951a0]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_a951a4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
