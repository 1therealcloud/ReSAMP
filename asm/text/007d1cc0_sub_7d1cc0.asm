.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aPaletteSize0Hi:byte
extern sub_7d3010:near
extern sub_7d3510:near
extern sub_7debd0:near
public sub_7d1cc0
public loc_7d1cf2
public loc_7d1d22
public loc_7d1d3c
public loc_7d1d5c
.text segment byte public use32 'CODE'
sub_7d1cc0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
test edi, edi
je near ptr loc_7d1d5c
mov esi, dword ptr [esp + 010h]
test esi, esi
je near ptr loc_7d1d5c
cmp word ptr [esi + 014h], 0
jne short loc_7d1cf2
push offset aPaletteSize0Hi
push edi
call near ptr sub_7d3510
add esp, 8
pop edi
pop esi
ret
loc_7d1cf2:
push 0
push 8
push esi
push edi
call near ptr sub_7d3010
xor eax, eax
mov ax, word ptr [esi + 014h]
add eax, eax
push eax
push edi
call near ptr sub_7debd0
mov dword ptr [edi + 01A8h], eax
xor eax, eax
add esp, 018h
cmp word ptr [esi + 014h], ax
jbe short loc_7d1d3c
mov ecx, dword ptr [esp + 014h]
push ebx
loc_7d1d22:
mov edx, dword ptr [edi + 01A8h]
mov bx, word ptr [ecx + eax*2]
mov word ptr [edx + eax*2], bx
xor edx, edx
mov dx, word ptr [esi + 014h]
inc eax
cmp eax, edx
jl short loc_7d1d22
pop ebx
loc_7d1d3c:
mov eax, dword ptr [edi + 01A8h]
mov ecx, dword ptr [esi + 8]
mov dword ptr [esi + 07Ch], eax
mov eax, dword ptr [esi + 0B8h]
or ecx, 040h
or al, 8
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0B8h], eax
loc_7d1d5c:
pop edi
pop esi
ret
db 090h
.text ends
end
