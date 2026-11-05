.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86d2a0:byte
extern unk_c1029c:byte
public sub_851a50
.text segment byte public use32 'CODE'
sub_851a50:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86d2a0]
fstp dword ptr ds:[unk_c1029c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
