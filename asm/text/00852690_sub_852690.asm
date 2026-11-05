.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86f648:byte
extern unk_c18ce8:byte
public sub_852690
.text segment byte public use32 'CODE'
sub_852690:
mov eax, dword ptr ds:[unk_86f648]
mov dword ptr ds:[unk_c18ce8], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
