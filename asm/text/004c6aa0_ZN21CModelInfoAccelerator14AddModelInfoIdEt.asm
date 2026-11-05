.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN21CModelInfoAccelerator14AddModelInfoIdEt
.text segment byte public use32 'CODE'
_ZN21CModelInfoAccelerator14AddModelInfoIdEt:
movzx eax, word ptr [ecx + 4]
mov edx, dword ptr [ecx]
push esi
mov si, word ptr [esp + 8]
mov word ptr [edx + eax*2], si
inc word ptr [ecx + 4]
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
