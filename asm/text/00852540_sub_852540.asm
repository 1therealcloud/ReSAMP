.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86f438:byte
extern unk_c18cbc:byte
public sub_852540
.text segment byte public use32 'CODE'
sub_852540:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86f438]
fstp dword ptr ds:[unk_c18cbc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
