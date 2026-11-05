.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c0f358:byte
public _sub_5B9F50
.text segment byte public use32 'CODE'
_sub_5B9F50:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
imul eax, eax, 015h
add eax, ecx
mov word ptr [eax*2 + unk_c0f358], 07D0h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
