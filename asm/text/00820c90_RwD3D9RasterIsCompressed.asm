.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
public _RwD3D9RasterIsCompressed
.text segment byte public use32 'CODE'
_RwD3D9RasterIsCompressed:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
mov al, byte ptr [ecx + eax*1 + 0Ah]
and al, 0F0h
neg al
sbb eax, eax
neg eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
