.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_870fc8:byte
extern unk_c1bff0:byte
public sub_853520
.text segment byte public use32 'CODE'
sub_853520:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_870fc8]
fstp dword ptr ds:[unk_c1bff0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
