.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c88064:byte
extern unk_c88068:byte
public sub_855760
.text segment byte public use32 'CODE'
sub_855760:
fld dword ptr ds:[unk_c88064]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c88068]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
