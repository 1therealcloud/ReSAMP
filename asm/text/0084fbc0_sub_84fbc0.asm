.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866ed8:byte
extern unk_bb4a64:byte
public sub_84fbc0
.text segment byte public use32 'CODE'
sub_84fbc0:
fld dword ptr ds:[unk_866ed8]
fmul dword ptr ds:[unk_866ed8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_bb4a64]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
