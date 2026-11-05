.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e0fc0:byte
extern unk_8e0fc4:byte
extern unk_8e0fc8:byte
extern unk_8e1fc8:byte
public sub_7eb0f0
.text segment byte public use32 'CODE'
sub_7eb0f0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_8e0fc0]
mov edx, dword ptr [esp + 8]
mov dword ptr [eax], ecx
mov eax, dword ptr ds:[unk_8e0fc4]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [edx], eax
mov edx, dword ptr [esp + 010h]
xor eax, eax
mov dword ptr [ecx], offset unk_8e0fc8
mov dword ptr [edx], offset unk_8e1fc8
ret
db 090h,090h
.text ends
end
