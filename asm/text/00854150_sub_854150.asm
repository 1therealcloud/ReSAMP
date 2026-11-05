.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c2b95c:byte
extern unk_c2b960:byte
public sub_854150
.text segment byte public use32 'CODE'
sub_854150:
fld dword ptr ds:[unk_c2b95c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c2b960]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
