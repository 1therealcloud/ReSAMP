.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_858b0c:byte
extern unk_9654ec:byte
public sub_849130
.text segment byte public use32 'CODE'
sub_849130:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_858b0c]
fstp dword ptr ds:[unk_9654ec]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
