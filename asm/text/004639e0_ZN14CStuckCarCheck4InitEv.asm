.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CStuckCarCheck4InitEv
public loc_463a20
.text segment byte public use32 'CODE'
_ZN14CStuckCarCheck4InitEv:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
mov dword ptr [esp + 010h], 0C59C4000h
mov edi, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0C59C4000h
mov esi, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0C59C4000h
mov ebx, dword ptr [esp + 018h]
lea eax, [ecx + 010h]
mov edx, 010h
xor ecx, ecx
jmp short loc_463a20
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_463a20:
lea ebp, [eax - 0Ch]
mov dword ptr [ebp], edi
mov dword ptr [eax - 010h], 0FFFFFFFFh
mov dword ptr [eax], 0FFFFFFFFh
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov byte ptr [eax + 0Ch], cl
mov byte ptr [eax + 0Dh], cl
mov byte ptr [eax + 0Eh], cl
mov byte ptr [eax + 0Fh], cl
mov byte ptr [eax + 010h], cl
mov byte ptr [eax + 011h], cl
mov dword ptr [ebp + 4], esi
add eax, 024h
dec edx
mov dword ptr [ebp + 8], ebx
jne short loc_463a20
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h
.text ends
end
