.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c98090:byte
public _RwD3D9GetCurrentD3DRenderTarget
.text segment byte public use32 'CODE'
_RwD3D9GetCurrentD3DRenderTarget:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax*4 + unk_c98090]
ret
db 090h,090h,090h,090h
.text ends
end
