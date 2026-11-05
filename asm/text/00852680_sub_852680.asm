.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86f648:byte
extern unk_c18ce4:byte
public sub_852680
.text segment byte public use32 'CODE'
sub_852680:
mov eax, dword ptr ds:[unk_86f648]
mov dword ptr ds:[unk_c18ce4], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
