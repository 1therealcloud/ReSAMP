.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbf74:byte
extern unk_8cbf78:byte
extern unk_8cc0b8:byte
extern unk_8cc0c0:byte
public sub_84d190
.text segment byte public use32 'CODE'
sub_84d190:
mov eax, dword ptr ds:[unk_8cbf74]
mov ecx, dword ptr ds:[unk_8cbf78]
mov dword ptr ds:[unk_8cc0b8], eax
mov dword ptr ds:[unk_8cc0c0], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
