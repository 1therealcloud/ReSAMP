.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_9654c4:byte
extern unk_9654c8:byte
public dummy_407A10
.text segment byte public use32 'CODE'
dummy_407A10:
mov eax, dword ptr [esp + 4]
mov byte ptr ds:[unk_9654c4], 1
mov dword ptr ds:[unk_9654c8], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
