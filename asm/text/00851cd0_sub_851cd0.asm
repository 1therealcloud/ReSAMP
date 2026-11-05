.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86d2e0:byte
extern unk_c17030:byte
public sub_851cd0
.text segment byte public use32 'CODE'
sub_851cd0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86d2e0]
fstp dword ptr ds:[unk_c17030]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
