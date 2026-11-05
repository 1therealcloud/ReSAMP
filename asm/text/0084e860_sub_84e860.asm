.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_864e2c:byte
extern unk_b7cb9c:byte
public sub_84e860
.text segment byte public use32 'CODE'
sub_84e860:
fld dword ptr ds:[unk_864e2c]
fmul dword ptr ds:[unk_864e2c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b7cb9c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
