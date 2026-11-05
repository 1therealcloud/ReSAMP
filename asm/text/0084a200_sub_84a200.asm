.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859ae8:byte
extern unk_977be0:byte
public sub_84a200
.text segment byte public use32 'CODE'
sub_84a200:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859ae8]
fstp dword ptr ds:[unk_977be0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
