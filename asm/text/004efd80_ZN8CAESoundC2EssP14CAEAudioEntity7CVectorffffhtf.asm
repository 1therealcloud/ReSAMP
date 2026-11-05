.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESound11SetPositionE7CVector:near
public _ZN8CAESoundC2EssP14CAEAudioEntity7CVectorffffhtf
.text segment byte public use32 'CODE'
_ZN8CAESoundC2EssP14CAEAudioEntity7CVectorffffhtf:
sub esp, 0Ch
mov ax, word ptr [esp + 010h]
mov dx, word ptr [esp + 014h]
mov word ptr [ecx], ax
mov eax, dword ptr [esp + 018h]
mov word ptr [ecx + 2], dx
push esi
xor esi, esi
mov dword ptr [ecx + 4], eax
mov eax, esi
lea edx, [ecx + 030h]
mov dword ptr [edx], eax
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 020h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [ecx + 8], esi
mov dword ptr [ecx + 010h], 0BF800000h
mov dword ptr [ecx + 0Ch], 0FFFFFFFFh
mov dword ptr [ecx + 03Ch], esi
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 018h], esi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound11SetPositionE7CVector
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 030h]
mov dword ptr [ecx + 014h], edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx + 018h], eax
mov eax, dword ptr [esp + 038h]
mov dword ptr [ecx + 01Ch], edx
mov dl, byte ptr [esp + 03Ch]
mov dword ptr [ecx + 050h], eax
mov ax, word ptr [esp + 040h]
mov byte ptr [ecx + 054h], dl
mov edx, dword ptr [esp + 044h]
mov word ptr [ecx + 056h], ax
mov word ptr [ecx + 05Eh], si
mov word ptr [ecx + 05Ch], si
mov dword ptr [ecx + 06Ch], esi
mov dword ptr [ecx + 020h], edx
mov word ptr [ecx + 058h], 1
mov dword ptr [ecx + 060h], 0C2C80000h
mov dword ptr [ecx + 064h], 03F800000h
mov word ptr [ecx + 070h], 0FFFFh
mov eax, ecx
pop esi
add esp, 0Ch
ret 034h
db 090h,090h,090h,090h,090h,090h
.text ends
end
