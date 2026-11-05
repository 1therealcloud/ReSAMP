.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86b960:byte
extern unk_c02b98:byte
public sub_850600
.text segment byte public use32 'CODE'
sub_850600:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86b960]
fstp dword ptr ds:[unk_c02b98]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
