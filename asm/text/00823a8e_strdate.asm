.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetLocalTime@4:byte
public __strdate
.text segment byte public use32 'CODE'
__strdate:
push ebp
mov ebp, esp
sub esp, 014h
push ebx
push esi
push edi
lea eax, [ebp - 014h]
push eax
call dword ptr ds:[__imp__GetLocalTime@4]
movzx eax, word ptr [ebp - 014h]
cdq
push 064h
pop ecx
idiv ecx
movzx esi, word ptr [ebp - 012h]
mov eax, esi
push 0Ah
pop esi
mov ecx, dword ptr [ebp + 8]
movzx edi, word ptr [ebp - 0Eh]
mov bl, 030h
and byte ptr [ecx + 8], 0
mov byte ptr [ecx + 5], 02Fh
mov byte ptr [ecx + 2], 02Fh
mov dword ptr [ebp - 4], edx
cdq
idiv esi
add al, bl
mov byte ptr [ecx], al
add dl, bl
mov byte ptr [ecx + 1], dl
mov eax, edi
cdq
idiv esi
pop edi
add al, bl
mov byte ptr [ecx + 3], al
mov eax, dword ptr [ebp - 4]
add dl, bl
mov byte ptr [ecx + 4], dl
cdq
idiv esi
pop esi
add al, bl
add dl, bl
mov byte ptr [ecx + 6], al
mov byte ptr [ecx + 7], dl
mov eax, ecx
pop ebx
leave
ret
.text ends
end
