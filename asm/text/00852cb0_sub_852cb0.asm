.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_870868:byte
extern unk_c1969c:byte
public sub_852cb0
.text segment byte public use32 'CODE'
sub_852cb0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_870868]
fstp dword ptr ds:[unk_c1969c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
