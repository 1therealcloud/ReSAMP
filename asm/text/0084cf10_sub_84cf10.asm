.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc68:byte
extern unk_b6ba3c:byte
public sub_84cf10
.text segment byte public use32 'CODE'
sub_84cf10:
mov eax, dword ptr ds:[unk_8cbc68]
mov dword ptr ds:[unk_b6ba3c], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
