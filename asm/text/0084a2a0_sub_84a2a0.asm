.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859b00:byte
extern unk_97d654:byte
public sub_84a2a0
.text segment byte public use32 'CODE'
sub_84a2a0:
fld dword ptr ds:[unk_859b00]
fmul dword ptr ds:[unk_859b00]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_97d654]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
