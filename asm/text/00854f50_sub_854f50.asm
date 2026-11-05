.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_87294c:byte
extern unk_c73c3c:byte
public sub_854f50
.text segment byte public use32 'CODE'
sub_854f50:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_87294c]
fstp dword ptr ds:[unk_c73c3c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
