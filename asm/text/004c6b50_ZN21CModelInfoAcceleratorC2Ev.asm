.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN21CModelInfoAcceleratorC2Ev
.text segment byte public use32 'CODE'
_ZN21CModelInfoAcceleratorC2Ev:
mov eax, ecx
xor ecx, ecx
mov word ptr [eax + 4], cx
mov byte ptr [eax + 01Bh], cl
mov dword ptr [eax], ecx
mov byte ptr [eax + 01Ah], cl
mov byte ptr [eax + 6], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
