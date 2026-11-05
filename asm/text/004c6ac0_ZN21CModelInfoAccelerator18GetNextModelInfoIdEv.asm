.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN21CModelInfoAccelerator18GetNextModelInfoIdEv
.text segment byte public use32 'CODE'
_ZN21CModelInfoAccelerator18GetNextModelInfoIdEv:
xor edx, edx
mov dx, word ptr [ecx + 4]
movzx eax, dx
push esi
mov esi, dword ptr [ecx]
mov ax, word ptr [esi + eax*2]
inc edx
mov word ptr [ecx + 4], dx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
