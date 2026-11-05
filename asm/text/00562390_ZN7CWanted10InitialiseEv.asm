.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CWanted10InitialiseEv
public loc_5623f0
.text segment byte public use32 'CODE'
_ZN7CWanted10InitialiseEv:
mov edx, ecx
mov al, byte ptr [edx + 01Eh]
and al, 0C0h
push ebx
xor ebx, ebx
mov byte ptr [edx + 01Eh], al
push edi
xor eax, eax
lea edi, [edx + 01F4h]
mov ecx, 0Ah
mov dword ptr [edx], ebx
mov dword ptr [edx + 4], ebx
mov dword ptr [edx + 8], ebx
mov dword ptr [edx + 0Ch], ebx
mov dword ptr [edx + 010h], ebx
mov byte ptr [edx + 018h], bl
mov byte ptr [edx + 019h], bl
mov byte ptr [edx + 01Ah], bl
mov word ptr [edx + 01Ch], bx
mov dword ptr [edx + 014h], 03F800000h
mov byte ptr [edx + 028h], bl
mov byte ptr [edx + 0298h], bl
mov dword ptr [edx + 02Ch], ebx
mov dword ptr [edx + 030h], ebx
mov byte ptr [edx + 01Bh], bl
rep stosd
lea eax, [edx + 034h]
mov ecx, 010h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5623f0:
mov dword ptr [eax], ebx
add eax, 01Ch
dec ecx
jne short loc_5623f0
pop edi
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
