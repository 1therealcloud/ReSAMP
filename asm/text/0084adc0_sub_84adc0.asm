.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859f4c:byte
extern unk_a95790:byte
public sub_84adc0
.text segment byte public use32 'CODE'
sub_84adc0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859f4c]
fstp dword ptr ds:[unk_a95790]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
