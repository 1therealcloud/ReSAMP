.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86db20:byte
extern unk_c178ec:byte
public sub_8520c0
.text segment byte public use32 'CODE'
sub_8520c0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86db20]
fstp dword ptr ds:[unk_c178ec]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
