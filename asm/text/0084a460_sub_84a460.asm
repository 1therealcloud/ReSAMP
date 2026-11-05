.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859c0c:byte
extern unk_97f660:byte
public sub_84a460
.text segment byte public use32 'CODE'
sub_84a460:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859c0c]
fstp dword ptr ds:[unk_97f660]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
