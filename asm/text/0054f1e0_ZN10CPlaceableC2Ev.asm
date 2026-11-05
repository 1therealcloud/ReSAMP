.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV10CPlaceable:byte
public _ZN10CPlaceableC2Ev
.text segment byte public use32 'CODE'
_ZN10CPlaceableC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], offset _ZTV10CPlaceable
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
