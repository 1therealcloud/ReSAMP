.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public sub_532d40
public loc_532d5f
public loc_532d62
.text segment byte public use32 'CODE'
sub_532d40:
movsx eax, word ptr [ecx + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ax, word ptr [ecx + 012h]
and ax, 07800h
cmp ax, 0800h
je short loc_532d5f
cmp ax, 01000h
jne short loc_532d62
loc_532d5f:
mov al, 1
ret
loc_532d62:
xor eax, eax
mov ax, word ptr [ecx + 012h]
shr eax, 0Ah
and al, 1
ret
db 090h,090h
.text ends
end
