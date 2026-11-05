.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_872628:byte
extern unk_c402fc:byte
public sub_8547f0
.text segment byte public use32 'CODE'
sub_8547f0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_872628]
fstp dword ptr ds:[unk_c402fc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
