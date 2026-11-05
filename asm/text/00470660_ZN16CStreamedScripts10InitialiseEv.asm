.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CStreamedScripts10InitialiseEv
public loc_470670
.text segment byte public use32 'CODE'
_ZN16CStreamedScripts10InitialiseEv:
push esi
lea eax, [ecx + 6]
mov esi, 052h
xor edx, edx
jmp short loc_470670
nop
nop
nop
loc_470670:
mov dword ptr [eax - 6], edx
mov byte ptr [eax - 2], dl
mov word ptr [eax], 0FFFFh
mov byte ptr [eax + 2], dl
mov dword ptr [eax + 016h], edx
add eax, 020h
dec esi
jne short loc_470670
mov dword ptr [ecx + 0A40h], edx
mov word ptr [ecx + 0A44h], dx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
