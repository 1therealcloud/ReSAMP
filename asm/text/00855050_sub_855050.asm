.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_87297c:byte
extern unk_c785fc:byte
public sub_855050
.text segment byte public use32 'CODE'
sub_855050:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_87297c]
fstp dword ptr ds:[unk_c785fc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
