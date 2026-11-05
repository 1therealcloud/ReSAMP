.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c1b334:byte
extern unk_c1b338:byte
public sub_853420
.text segment byte public use32 'CODE'
sub_853420:
fld dword ptr ds:[unk_c1b334]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c1b338]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
