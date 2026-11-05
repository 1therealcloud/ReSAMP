.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e26e0:byte
public sub_80aa60
.text segment byte public use32 'CODE'
sub_80aa60:
mov eax, dword ptr [esp + 4]
and eax, 0FFh
mov dword ptr ds:[unk_8e26e0], eax
ret
db 090h
.text ends
end
