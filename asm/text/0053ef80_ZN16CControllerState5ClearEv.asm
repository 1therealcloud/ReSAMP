.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CControllerState5ClearEv
.text segment byte public use32 'CODE'
_ZN16CControllerState5ClearEv:
xor eax, eax
mov word ptr [ecx + 6], ax
mov word ptr [ecx + 4], ax
mov word ptr [ecx + 2], ax
mov word ptr [ecx], ax
mov word ptr [ecx + 0Eh], ax
mov word ptr [ecx + 0Ch], ax
mov word ptr [ecx + 0Ah], ax
mov word ptr [ecx + 8], ax
mov word ptr [ecx + 016h], ax
mov word ptr [ecx + 014h], ax
mov word ptr [ecx + 012h], ax
mov word ptr [ecx + 010h], ax
mov word ptr [ecx + 01Ah], ax
mov word ptr [ecx + 018h], ax
mov word ptr [ecx + 022h], ax
mov word ptr [ecx + 020h], ax
mov word ptr [ecx + 01Eh], ax
mov word ptr [ecx + 01Ch], ax
mov word ptr [ecx + 026h], ax
mov word ptr [ecx + 024h], ax
mov word ptr [ecx + 028h], ax
mov word ptr [ecx + 02Ah], ax
mov word ptr [ecx + 02Ch], ax
mov word ptr [ecx + 02Eh], ax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
