.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_868b30:byte
extern unk_bc40c8:byte
public sub_8501a0
.text segment byte public use32 'CODE'
sub_8501a0:
fld dword ptr ds:[unk_868b30]
fmul dword ptr ds:[unk_868b30]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_bc40c8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
