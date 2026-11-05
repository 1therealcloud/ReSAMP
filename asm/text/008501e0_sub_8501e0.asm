.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_868b30:byte
extern unk_bc40d0:byte
public sub_8501e0
.text segment byte public use32 'CODE'
sub_8501e0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_868b30]
fstp dword ptr ds:[unk_bc40d0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
