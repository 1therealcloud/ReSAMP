.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_97d654:byte
extern unk_97d658:byte
public sub_84a2c0
.text segment byte public use32 'CODE'
sub_84a2c0:
fld dword ptr ds:[unk_97d654]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_97d658]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
