.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_866dac:byte
extern unk_bb4214:byte
public sub_84f980
.text segment byte public use32 'CODE'
sub_84f980:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_866dac]
fstp dword ptr ds:[unk_bb4214]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
