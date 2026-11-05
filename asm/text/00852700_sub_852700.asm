.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86f820:byte
extern unk_c18d14:byte
public sub_852700
.text segment byte public use32 'CODE'
sub_852700:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86f820]
fstp dword ptr ds:[unk_c18d14]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
