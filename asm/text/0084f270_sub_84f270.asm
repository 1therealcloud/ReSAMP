.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866cc0:byte
extern unk_bab350:byte
public sub_84f270
.text segment byte public use32 'CODE'
sub_84f270:
fld dword ptr ds:[unk_866cc0]
fmul dword ptr ds:[unk_866cc0]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_bab350]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
