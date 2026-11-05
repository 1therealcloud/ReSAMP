.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86f430:byte
extern unk_c18cb0:byte
public sub_8524e0
.text segment byte public use32 'CODE'
sub_8524e0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86f430]
fstp dword ptr ds:[unk_c18cb0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
