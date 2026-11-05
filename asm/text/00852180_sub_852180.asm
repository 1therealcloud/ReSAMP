.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86e670:byte
extern unk_c18bf8:byte
public sub_852180
.text segment byte public use32 'CODE'
sub_852180:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86e670]
fstp dword ptr ds:[unk_c18bf8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
