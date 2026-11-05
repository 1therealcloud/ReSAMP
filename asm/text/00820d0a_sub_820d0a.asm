.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9abe0:byte
public sub_820d0a
.text segment byte public use32 'CODE'
sub_820d0a:
mov eax, dword ptr ds:[unk_c9abe0]
mov dword ptr [ecx], eax
mov dword ptr ds:[unk_c9abe0], ecx
ret
.text ends
end
