.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvR8G8B8A8ToV8U8
.text segment byte public use32 'CODE'
_D3D9ConvR8G8B8A8ToV8U8:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
mov ch, byte ptr [eax + 1]
mov cl, byte ptr [eax]
mov eax, ecx
ret
db 090h,090h
.text ends
end
