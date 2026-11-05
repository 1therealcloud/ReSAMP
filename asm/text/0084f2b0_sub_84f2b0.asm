.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_866cc0:byte
extern unk_bab358:byte
public sub_84f2b0
.text segment byte public use32 'CODE'
sub_84f2b0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_866cc0]
fstp dword ptr ds:[unk_bab358]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
