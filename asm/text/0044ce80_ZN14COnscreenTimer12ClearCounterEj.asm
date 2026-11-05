.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14COnscreenTimer12ClearCounterEj
public loc_44ce90
public loc_44cea3
.text segment byte public use32 'CODE'
_ZN14COnscreenTimer12ClearCounterEj:
push esi
mov esi, dword ptr [esp + 8]
lea eax, [ecx + 040h]
mov ecx, 4
xor edx, edx
nop
loc_44ce90:
cmp dword ptr [eax], esi
jne short loc_44cea3
mov dword ptr [eax], edx
mov dword ptr [eax + 4], edx
mov byte ptr [eax + 8], dl
mov word ptr [eax + 012h], dx
mov byte ptr [eax + 03Eh], dl
loc_44cea3:
add eax, 044h
dec ecx
jne short loc_44ce90
pop esi
ret 4
db 090h,090h,090h
.text ends
end
