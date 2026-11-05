.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872528:byte
extern unk_c3e048:byte
public sub_854670
.text segment byte public use32 'CODE'
sub_854670:
fld dword ptr ds:[unk_872528]
fmul dword ptr ds:[unk_872528]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c3e048]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
