.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_87217c:byte
extern unk_c279bc:byte
public sub_854030
.text segment byte public use32 'CODE'
sub_854030:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_87217c]
fstp dword ptr ds:[unk_c279bc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
