.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_862e4c:byte
extern unk_b6bc80:byte
public sub_84d550
.text segment byte public use32 'CODE'
sub_84d550:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_862e4c]
fstp dword ptr ds:[unk_b6bc80]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
