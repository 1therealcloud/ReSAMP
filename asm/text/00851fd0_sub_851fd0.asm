.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86d618:byte
extern unk_c177cc:byte
public sub_851fd0
.text segment byte public use32 'CODE'
sub_851fd0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86d618]
fstp dword ptr ds:[unk_c177cc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
