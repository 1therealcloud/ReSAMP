.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_bc4068:byte
extern unk_bc406c:byte
public sub_8500e0
.text segment byte public use32 'CODE'
sub_8500e0:
fld dword ptr ds:[unk_bc4068]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_bc406c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
