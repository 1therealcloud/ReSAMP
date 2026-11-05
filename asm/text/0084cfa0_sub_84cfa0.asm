.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_862d6c:byte
extern unk_b6ba48:byte
extern unk_b6ba50:byte
public sub_84cfa0
.text segment byte public use32 'CODE'
sub_84cfa0:
fld dword ptr ds:[unk_b6ba48]
fmul dword ptr ds:[unk_862d6c]
fstp dword ptr ds:[unk_b6ba50]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
