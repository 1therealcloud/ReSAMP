.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859b00:byte
extern unk_97d65c:byte
public sub_84a2e0
.text segment byte public use32 'CODE'
sub_84a2e0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859b00]
fstp dword ptr ds:[unk_97d65c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
