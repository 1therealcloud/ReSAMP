.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85a0cc:byte
extern unk_a957d0:byte
public sub_84afc0
.text segment byte public use32 'CODE'
sub_84afc0:
fld dword ptr ds:[unk_85a0cc]
fmul dword ptr ds:[unk_85a0cc]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a957d0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
