.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_858c04:byte
extern unk_9655f0:byte
public sub_849310
.text segment byte public use32 'CODE'
sub_849310:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_858c04]
fstp dword ptr ds:[unk_9655f0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
