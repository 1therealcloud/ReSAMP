.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e6378:byte
public CStreaming__isSpecialActorLoaded
.text segment byte public use32 'CODE'
CStreaming__isSpecialActorLoaded:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*4]
mov dl, byte ptr [eax*4 + unk_8e6378]
xor ecx, ecx
cmp dl, 1
sete cl
mov al, cl
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
