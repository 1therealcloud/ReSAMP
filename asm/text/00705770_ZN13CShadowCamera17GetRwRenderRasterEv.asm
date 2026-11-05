.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN13CShadowCamera17GetRwRenderRasterEv
.text segment byte public use32 'CODE'
_ZN13CShadowCamera17GetRwRenderRasterEv:
mov eax, dword ptr [ecx]
mov eax, dword ptr [eax + 060h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
