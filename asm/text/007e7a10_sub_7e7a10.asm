.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7e7a10
public loc_7e7a7c
public loc_7e7a85
public loc_7e7ae5
public loc_7e7aee
public loc_7e7b35
public loc_7e7b6e
public loc_7e7bea
public loc_7e7bf3
public loc_7e7c55
public loc_7e7c5e
public loc_7e7cae
public loc_7e7ce7
.text segment byte public use32 'CODE'
sub_7e7a10:
mov eax, dword ptr [esp + 4]
mov edx, 2
push ebx
push esi
mov ecx, dword ptr [eax + 016B4h]
shl edx, cl
or word ptr [eax + 016B0h], dx
cmp ecx, 0Dh
jle short loc_7e7a7c
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov esi, 2
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 8]
mov bl, byte ptr [eax + 016B1h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 016B4h]
mov ebx, dword ptr [eax + 014h]
mov cl, 010h
sub cl, dl
inc ebx
shr si, cl
add edx, -0Dh
mov dword ptr [eax + 014h], ebx
mov dword ptr [eax + 016B4h], edx
mov word ptr [eax + 016B0h], si
jmp short loc_7e7a85
loc_7e7a7c:
add ecx, 3
mov dword ptr [eax + 016B4h], ecx
loc_7e7a85:
mov ecx, dword ptr [eax + 016B4h]
xor edx, edx
shl edx, cl
or word ptr [eax + 016B0h], dx
cmp ecx, 9
jle short loc_7e7ae5
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
xor esi, esi
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 8]
mov bl, byte ptr [eax + 016B1h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 016B4h]
mov ebx, dword ptr [eax + 014h]
mov cl, 010h
sub cl, dl
inc ebx
shr si, cl
add edx, -9
mov dword ptr [eax + 014h], ebx
mov dword ptr [eax + 016B4h], edx
mov word ptr [eax + 016B0h], si
jmp short loc_7e7aee
loc_7e7ae5:
add ecx, 7
mov dword ptr [eax + 016B4h], ecx
loc_7e7aee:
mov ecx, dword ptr [eax + 016B4h]
xor esi, esi
cmp ecx, 010h
jne short loc_7e7b35
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
inc ecx
mov word ptr [eax + 016B0h], si
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 016B4h], esi
jmp short loc_7e7b6e
loc_7e7b35:
cmp ecx, 8
jl short loc_7e7b6e
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
movzx cx, byte ptr [eax + 016B1h]
mov word ptr [eax + 016B0h], cx
mov ecx, dword ptr [eax + 016B4h]
inc edx
add ecx, -8
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 016B4h], ecx
loc_7e7b6e:
mov ecx, dword ptr [eax + 016B4h]
mov edx, dword ptr [eax + 016ACh]
sub edx, ecx
add edx, 0Bh
cmp edx, 9
jge near ptr loc_7e7ce7
mov edx, 2
shl edx, cl
or word ptr [eax + 016B0h], dx
cmp ecx, 0Dh
jle short loc_7e7bea
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
mov ebx, 2
shr bx, cl
add edx, -0Dh
mov dword ptr [eax + 016B4h], edx
mov word ptr [eax + 016B0h], bx
jmp short loc_7e7bf3
loc_7e7bea:
add ecx, 3
mov dword ptr [eax + 016B4h], ecx
loc_7e7bf3:
mov ecx, dword ptr [eax + 016B4h]
xor edx, edx
shl edx, cl
or word ptr [eax + 016B0h], dx
cmp ecx, 9
jle short loc_7e7c55
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
xor ebx, ebx
shr bx, cl
add edx, -9
mov dword ptr [eax + 016B4h], edx
mov word ptr [eax + 016B0h], bx
jmp short loc_7e7c5e
loc_7e7c55:
add ecx, 7
mov dword ptr [eax + 016B4h], ecx
loc_7e7c5e:
mov ecx, dword ptr [eax + 016B4h]
cmp ecx, 010h
jne short loc_7e7cae
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
inc ecx
mov word ptr [eax + 016B0h], si
mov dword ptr [eax + 016B4h], esi
pop esi
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 016ACh], 7
pop ebx
ret
loc_7e7cae:
cmp ecx, 8
jl short loc_7e7ce7
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
movzx cx, byte ptr [eax + 016B1h]
mov word ptr [eax + 016B0h], cx
mov ecx, dword ptr [eax + 016B4h]
inc edx
add ecx, -8
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 016B4h], ecx
loc_7e7ce7:
pop esi
mov dword ptr [eax + 016ACh], 7
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
