.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CGrassRenderer___triPlantBuffer:byte
extern _ZN17CPPTriPlantBuffer5FlushEv:near
public _ZN14CGrassRenderer19FlushTriPlantBufferEv
.text segment byte public use32 'CODE'
_ZN14CGrassRenderer19FlushTriPlantBufferEv:
mov ecx, offset CGrassRenderer___triPlantBuffer
jmp near ptr _ZN17CPPTriPlantBuffer5FlushEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
