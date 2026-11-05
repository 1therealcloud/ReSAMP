.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts16CommandsExecutedE:byte
extern _opcodeHandlerTable:byte
public _ZN14CRunningScript17ProcessOneCommandEv
.text segment byte public use32 'CODE'
_ZN14CRunningScript17ProcessOneCommandEv:
inc word ptr ds:[_ZN11CTheScripts16CommandsExecutedE]
mov edx, dword ptr [ecx + 014h]
xor eax, eax
mov ax, word ptr [edx]
add edx, 2
mov dword ptr [ecx + 014h], edx
push esi
mov edx, eax
and eax, 07FFFh
shr edx, 0Fh
movsx esi, ax
and dl, 1
mov byte ptr [ecx + 0D2h], dl
mov eax, 051EB851Fh
imul esi
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
mov edx, dword ptr [edx*4 + _opcodeHandlerTable]
push esi
call edx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
