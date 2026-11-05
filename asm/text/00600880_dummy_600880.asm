.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sprintf:near
extern unk_8d2378:byte
public dummy_600880
.text segment byte public use32 'CODE'
dummy_600880:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax*4 + unk_8d2378]
mov edx, dword ptr [esp + 8]
push ecx
push edx
call near ptr sprintf
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
