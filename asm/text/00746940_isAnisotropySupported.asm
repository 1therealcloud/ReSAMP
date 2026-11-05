.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9GetCaps:near
extern _anisotropySupported:byte
public isAnisotropySupported
.text segment byte public use32 'CODE'
isAnisotropySupported:
call near ptr _RwD3D9GetCaps
mov eax, dword ptr [eax + 024h]
shr eax, 011h
and al, 1
mov byte ptr ds:[_anisotropySupported], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
