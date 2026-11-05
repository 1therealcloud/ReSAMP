.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8ae618:byte
extern unk_8ae61c:byte
extern unk_b613b8:byte
public sub_84c820
.text segment byte public use32 'CODE'
sub_84c820:
fld dword ptr ds:[unk_8ae61c]
fsub dword ptr ds:[unk_8ae618]
fstp dword ptr ds:[unk_b613b8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
