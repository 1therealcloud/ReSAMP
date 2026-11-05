.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86c6b8:byte
extern unk_c09904:byte
public sub_851250
.text segment byte public use32 'CODE'
sub_851250:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86c6b8]
fstp dword ptr ds:[unk_c09904]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
