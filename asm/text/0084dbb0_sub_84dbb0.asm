.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86391c:byte
extern unk_b71814:byte
public sub_84dbb0
.text segment byte public use32 'CODE'
sub_84dbb0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86391c]
fstp dword ptr ds:[unk_b71814]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
