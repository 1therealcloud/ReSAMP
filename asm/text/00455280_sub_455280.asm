.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_9788da:byte
public _sub_455280
.text segment byte public use32 'CODE'
_sub_455280:
mov ecx, dword ptr [esp + 4]
mov eax, ecx
shl eax, 5
movzx eax, word ptr [eax + unk_9788da]
shl eax, 010h
or eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
