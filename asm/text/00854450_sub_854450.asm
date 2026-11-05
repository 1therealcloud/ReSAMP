.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_87235c:byte
extern unk_c38054:byte
public sub_854450
.text segment byte public use32 'CODE'
sub_854450:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_87235c]
fstp dword ptr ds:[unk_c38054]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
