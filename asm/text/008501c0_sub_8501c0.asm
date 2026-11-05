.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_bc40c8:byte
extern unk_bc40cc:byte
public sub_8501c0
.text segment byte public use32 'CODE'
sub_8501c0:
fld dword ptr ds:[unk_bc40c8]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_bc40cc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
