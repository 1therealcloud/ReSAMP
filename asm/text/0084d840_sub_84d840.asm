.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86328c:byte
extern unk_b70174:byte
public sub_84d840
.text segment byte public use32 'CODE'
sub_84d840:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86328c]
fstp dword ptr ds:[unk_b70174]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
