.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CStuckCarCheck17ResetArrayElementEt
.text segment byte public use32 'CODE'
_ZN14CStuckCarCheck17ResetArrayElementEt:
sub esp, 0Ch
movzx eax, word ptr [esp + 010h]
lea eax, [eax + eax*8]
lea eax, [ecx + eax*4]
mov dword ptr [esp], 0C59C4000h
mov edx, dword ptr [esp]
lea ecx, [eax + 4]
mov dword ptr [ecx], edx
mov dword ptr [esp + 4], 0C59C4000h
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + 4], edx
mov dword ptr [esp + 8], 0C59C4000h
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], edx
xor ecx, ecx
mov dword ptr [eax], 0FFFFFFFFh
mov dword ptr [eax + 010h], 0FFFFFFFFh
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov byte ptr [eax + 01Ch], cl
mov byte ptr [eax + 01Dh], cl
mov byte ptr [eax + 01Eh], cl
mov byte ptr [eax + 01Fh], cl
mov byte ptr [eax + 020h], cl
mov byte ptr [eax + 021h], cl
add esp, 0Ch
ret 4
jmp short _ZN14CStuckCarCheck17ResetArrayElementEt+6
nop
nop
nop
nop
nop
nop
.text ends
end
