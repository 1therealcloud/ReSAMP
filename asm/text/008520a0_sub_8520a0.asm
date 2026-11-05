.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c178e4:byte
extern unk_c178e8:byte
public sub_8520a0
.text segment byte public use32 'CODE'
sub_8520a0:
fld dword ptr ds:[unk_c178e4]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c178e8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
