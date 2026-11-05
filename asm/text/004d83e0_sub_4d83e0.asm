.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_4F11D0:near
public sub_4d83e0
public loc_4d8400
public loc_4d8430
.text segment byte public use32 'CODE'
sub_4d83e0:
push ebx
push esi
mov esi, ecx
lea ecx, [esi + 0E14h]
call near ptr dummy_4F11D0
lea eax, [esi + 6]
lea ecx, [esi + 0110h]
mov edx, 040h
xor ebx, ebx
nop
loc_4d8400:
mov word ptr [eax + 08Ah], bx
mov dword ptr [ecx], 0C47A0000h
mov word ptr [eax], bx
add ecx, 4
add eax, 2
dec edx
jne short loc_4d8400
lea eax, [esi + 0688h]
mov ecx, 012Ch
or edx, 0FFFFFFFFh
jmp short loc_4d8430
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4d8430:
mov word ptr [eax - 0258h], dx
mov word ptr [eax], dx
add eax, 2
dec ecx
jne short loc_4d8430
mov eax, 03F800000h
mov dword ptr [esi + 0410h], eax
mov dword ptr [esi + 0414h], eax
mov dword ptr [esi + 0418h], eax
mov dword ptr [esi + 041Ch], eax
mov dword ptr [esi + 0420h], eax
mov dword ptr [esi + 0424h], eax
mov word ptr [esi + 08Ch], bx
mov byte ptr [esi + 0DA8h], bl
mov byte ptr [esi + 1], bl
mov byte ptr [esi], bl
mov byte ptr [esi + 5], dl
mov dword ptr [esi + 088h], 0FFFFD8F0h
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
