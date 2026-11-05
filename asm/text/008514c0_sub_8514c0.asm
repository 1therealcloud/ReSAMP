.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86c8b0:byte
extern unk_c0b050:byte
public sub_8514c0
.text segment byte public use32 'CODE'
sub_8514c0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86c8b0]
fstp dword ptr ds:[unk_c0b050]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
