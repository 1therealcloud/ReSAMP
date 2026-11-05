.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859c18:byte
extern unk_a430ac:byte
public sub_84a520
.text segment byte public use32 'CODE'
sub_84a520:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859c18]
fstp dword ptr ds:[unk_a430ac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
