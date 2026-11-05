.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern __rwD3D9CheckRasterFormat:near
extern __rwD3D9CheckRasterSize:near
extern __rwD3D9ImageFindFormat:near
public __rwD3D9ImageFindRasterFormat
public loc_7fff3b
public loc_7fff63
public loc_7fff8d
public loc_7fff9f
public loc_7fffcc
.text segment byte public use32 'CODE'
__rwD3D9ImageFindRasterFormat:
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
mov esi, dword ptr [esp + 020h]
mov ecx, dword ptr [ebp + 4]
lea eax, [ebx + 0Ch]
push edi
mov edi, esi
mov dword ptr [eax], ecx
mov edx, dword ptr [ebp + 8]
lea ecx, [ebx + 010h]
and edi, 7
cmp edi, 5
mov dword ptr [ebx + 014h], 0
mov dword ptr [ecx], edx
db 077h,06Bh ; ja 0x7fff9f
db 0FFh,024h,0BDh,0CCh,0FFh,07Fh,00h ; jmp dword ptr [edi*4 + 0x7fffcc]
loc_7fff3b:
push esi
push ecx
push eax
call near ptr __rwD3D9CheckRasterSize
push ebp
call near ptr __rwD3D9ImageFindFormat
and esi, 0FFFF6FFFh
or eax, esi
push eax
push ebx
call near ptr __rwD3D9CheckRasterFormat
add esp, 018h
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7fff63:
push esi
push ecx
push eax
call near ptr __rwD3D9CheckRasterSize
push ebp
call near ptr __rwD3D9ImageFindFormat
and esi, 09000h
or eax, esi
or edi, eax
push edi
push ebx
call near ptr __rwD3D9CheckRasterFormat
add esp, 018h
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7fff8d:
push esi
push ebx
call near ptr __rwD3D9CheckRasterFormat
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7fff9f:
push 08000000Dh
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7fffcc:
dd offset loc_7fff3b
db 08Dh,0FFh,07Fh,00h,08Dh,0FFh,07Fh,00h,09Fh,0FFh,07Fh,00h,063h,0FFh,07Fh,00h
db 063h,0FFh,07Fh,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
