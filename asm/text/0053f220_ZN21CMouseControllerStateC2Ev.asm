.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN21CMouseControllerStateC2Ev
.text segment byte public use32 'CODE'
_ZN21CMouseControllerStateC2Ev:
mov eax, ecx
xor ecx, ecx
mov byte ptr [eax], cl
mov byte ptr [eax + 1], cl
mov byte ptr [eax + 2], cl
mov byte ptr [eax + 3], cl
mov byte ptr [eax + 4], cl
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
mov byte ptr [eax + 5], cl
mov byte ptr [eax + 6], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
