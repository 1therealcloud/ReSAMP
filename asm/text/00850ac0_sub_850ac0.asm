.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86c114:byte
extern unk_c0919c:byte
public sub_850ac0
.text segment byte public use32 'CODE'
sub_850ac0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86c114]
fstp dword ptr ds:[unk_c0919c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
