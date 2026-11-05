.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9abe0:byte
public sub_820d9f
.text segment byte public use32 'CODE'
sub_820d9f:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr ds:[unk_c9abe0]
mov dword ptr [eax], ecx
mov dword ptr ds:[unk_c9abe0], eax
ret 4
.text ends
end
