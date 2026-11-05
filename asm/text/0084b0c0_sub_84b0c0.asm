.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85a328:byte
extern unk_a957f0:byte
public sub_84b0c0
.text segment byte public use32 'CODE'
sub_84b0c0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85a328]
fstp dword ptr ds:[unk_a957f0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
