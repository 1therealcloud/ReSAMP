.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863b54:byte
extern unk_b74228:byte
public sub_84e280
.text segment byte public use32 'CODE'
sub_84e280:
fld dword ptr ds:[unk_863b54]
fmul dword ptr ds:[unk_863b54]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b74228]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
