.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c18f68:byte
extern unk_c18f6c:byte
public sub_852910
.text segment byte public use32 'CODE'
sub_852910:
fld dword ptr ds:[unk_c18f68]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c18f6c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
