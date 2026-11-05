.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e78b0:near
extern sub_7e8260:near
extern sub_7e87b0:near
extern sub_7e88a0:near
extern sub_7e8e70:near
extern sub_7e9280:near
extern unk_883864:byte
extern unk_883878:byte
extern unk_883cf8:byte
public sub_7e7d00
public loc_7e7d2c
public loc_7e7d49
public loc_7e7d6c
public loc_7e7d79
public loc_7e7d8a
public loc_7e7de1
public loc_7e7df9
public loc_7e7e27
public loc_7e7e2a
public loc_7e7e2c
public loc_7e7e50
public loc_7e7ec5
public loc_7e7ede
public loc_7e7ef6
public loc_7e7f57
public loc_7e7f70
public loc_7e7ff5
public loc_7e8007
public loc_7e8072
public loc_7e8084
public loc_7e80f3
public loc_7e810c
public loc_7e811a
public loc_7e8190
public loc_7e81b1
public loc_7e81be
public loc_7e81e9
public loc_7e81f4
public loc_7e8208
public loc_7e821c
public loc_7e8257
.text segment byte public use32 'CODE'
sub_7e7d00:
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
mov esi, dword ptr [esp + 010h]
push edi
xor ebx, ebx
xor edi, edi
cmp dword ptr [esi + 07Ch], ebx
jle near ptr loc_7e7e27
cmp byte ptr [esi + 01Ch], 2
jne short loc_7e7d8a
xor edx, edx
lea eax, [esi + 08Ch]
mov ecx, 7
loc_7e7d2c:
xor edi, edi
mov di, word ptr [eax]
add eax, 4
add edx, edi
dec ecx
jne short loc_7e7d2c
lea eax, [esi + 0A8h]
mov ecx, 079h
mov edi, 080h
loc_7e7d49:
xor ebp, ebp
mov bp, word ptr [eax]
add eax, 4
add ebx, ebp
dec ecx
jne short loc_7e7d49
cmp edi, 0100h
jge short loc_7e7d79
mov eax, 0100h
lea ecx, [esi + edi*4 + 08Ch]
sub eax, edi
loc_7e7d6c:
xor edi, edi
mov di, word ptr [ecx]
add ecx, 4
add edx, edi
dec eax
jne short loc_7e7d6c
loc_7e7d79:
mov ebp, dword ptr [esp + 01Ch]
shr ebx, 2
cmp edx, ebx
setbe al
mov byte ptr [esi + 01Ch], al
xor ebx, ebx
loc_7e7d8a:
lea ecx, [esi + 0B10h]
push ecx
push esi
call near ptr sub_7e8260
lea edx, [esi + 0B1Ch]
push edx
push esi
call near ptr sub_7e8260
mov eax, dword ptr [esi + 0B14h]
lea ecx, [esi + 08Ch]
push eax
push ecx
push esi
call near ptr sub_7e87b0
mov edx, dword ptr [esi + 0B20h]
lea eax, [esi + 0980h]
push edx
push eax
push esi
call near ptr sub_7e87b0
lea ecx, [esi + 0B28h]
push ecx
push esi
call near ptr sub_7e8260
add esp, 030h
mov eax, 012h
loc_7e7de1:
xor edx, edx
mov dl, byte ptr [eax + unk_883864]
cmp word ptr [esi + edx*4 + 0A76h], bx
jne short loc_7e7df9
dec eax
cmp eax, 3
jge short loc_7e7de1
loc_7e7df9:
mov edx, dword ptr [esi + 016A0h]
lea ecx, [eax + eax*2 + 011h]
add edx, ecx
mov edi, eax
mov eax, dword ptr [esi + 016A4h]
mov ecx, edx
add ecx, 0Ah
add eax, 0Ah
shr ecx, 3
shr eax, 3
cmp eax, ecx
mov dword ptr [esi + 016A0h], edx
ja short loc_7e7e2c
jmp short loc_7e7e2a
loc_7e7e27:
lea eax, [ebp + 5]
loc_7e7e2a:
mov ecx, eax
loc_7e7e2c:
lea edx, [ebp + 4]
cmp edx, ecx
ja short loc_7e7e50
mov edx, dword ptr [esp + 018h]
cmp edx, ebx
je short loc_7e7e50
mov eax, dword ptr [esp + 020h]
push eax
push ebp
push edx
push esi
call near ptr sub_7e78b0
add esp, 010h
jmp near ptr loc_7e81e9
loc_7e7e50:
cmp eax, ecx
mov ecx, dword ptr [esi + 016B4h]
jne near ptr loc_7e7ef6
cmp ecx, 0Dh
jle short loc_7e7ec5
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 01Ch], ebx
lea eax, [edx + 2]
mov edx, eax
shl edx, cl
mov ecx, dword ptr [esi + 014h]
or word ptr [esi + 016B0h], dx
mov edx, dword ptr [esi + 8]
mov bl, byte ptr [esi + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 8]
mov bl, byte ptr [esi + 016B1h]
inc ecx
mov dword ptr [esi + 014h], ecx
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [esi + 016B4h]
mov ebp, dword ptr [esi + 014h]
mov cl, 010h
mov ebx, dword ptr [esp + 01Ch]
sub cl, dl
shr ax, cl
inc ebp
add edx, -0Dh
mov dword ptr [esi + 014h], ebp
mov dword ptr [esi + 016B4h], edx
mov word ptr [esi + 016B0h], ax
jmp short loc_7e7ede
loc_7e7ec5:
mov eax, dword ptr [esp + 020h]
add eax, 2
shl eax, cl
or word ptr [esi + 016B0h], ax
add ecx, 3
mov dword ptr [esi + 016B4h], ecx
loc_7e7ede:
push offset unk_883cf8
push offset unk_883878
push esi
call near ptr sub_7e8e70
add esp, 0Ch
jmp near ptr loc_7e81e9
loc_7e7ef6:
cmp ecx, 0Dh
jle short loc_7e7f57
mov edx, dword ptr [esp + 020h]
lea eax, [edx + 4]
mov edx, eax
shl edx, cl
mov ecx, dword ptr [esi + 014h]
or word ptr [esi + 016B0h], dx
mov edx, dword ptr [esi + 8]
mov bl, byte ptr [esi + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [esi + 014h]
mov bl, byte ptr [esi + 016B1h]
inc edx
mov dword ptr [esi + 014h], edx
mov ecx, edx
mov edx, dword ptr [esi + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 016B4h]
inc ecx
mov dword ptr [esi + 014h], ecx
mov cl, 010h
sub cl, dl
shr ax, cl
add edx, -0Dh
mov dword ptr [esi + 016B4h], edx
mov word ptr [esi + 016B0h], ax
jmp short loc_7e7f70
loc_7e7f57:
mov eax, dword ptr [esp + 020h]
add eax, 4
shl eax, cl
or word ptr [esi + 016B0h], ax
add ecx, 3
mov dword ptr [esi + 016B4h], ecx
loc_7e7f70:
mov ebp, dword ptr [esi + 0B20h]
mov ebx, dword ptr [esi + 0B14h]
mov ecx, dword ptr [esi + 016B4h]
inc edi
inc ebp
inc ebx
cmp ecx, 0Bh
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 018h], ebx
lea eax, [ebx - 0101h]
jle short loc_7e7ff5
mov edx, eax
mov dword ptr [esp + 014h], ebx
shl edx, cl
mov ecx, dword ptr [esi + 014h]
or word ptr [esi + 016B0h], dx
mov edx, dword ptr [esi + 8]
mov bl, byte ptr [esi + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [esi + 014h]
mov bl, byte ptr [esi + 016B1h]
inc edx
mov dword ptr [esi + 014h], edx
mov ecx, edx
mov edx, dword ptr [esi + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 016B4h]
inc ecx
mov dword ptr [esi + 014h], ecx
mov cl, 010h
mov ebx, dword ptr [esp + 014h]
sub cl, dl
shr ax, cl
add edx, -0Bh
mov dword ptr [esi + 016B4h], edx
mov word ptr [esi + 016B0h], ax
jmp short loc_7e8007
loc_7e7ff5:
shl eax, cl
or word ptr [esi + 016B0h], ax
add ecx, 5
mov dword ptr [esi + 016B4h], ecx
loc_7e8007:
mov ecx, dword ptr [esi + 016B4h]
lea eax, [ebp - 1]
cmp ecx, 0Bh
jle short loc_7e8072
mov edx, eax
mov dword ptr [esp + 014h], ebx
shl edx, cl
mov ecx, dword ptr [esi + 014h]
or word ptr [esi + 016B0h], dx
mov edx, dword ptr [esi + 8]
mov bl, byte ptr [esi + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [esi + 014h]
mov bl, byte ptr [esi + 016B1h]
inc edx
mov dword ptr [esi + 014h], edx
mov ecx, edx
mov edx, dword ptr [esi + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 016B4h]
inc ecx
mov dword ptr [esi + 014h], ecx
mov cl, 010h
mov ebx, dword ptr [esp + 014h]
sub cl, dl
shr ax, cl
add edx, -0Bh
mov dword ptr [esi + 016B4h], edx
mov word ptr [esi + 016B0h], ax
jmp short loc_7e8084
loc_7e8072:
shl eax, cl
or word ptr [esi + 016B0h], ax
add ecx, 5
mov dword ptr [esi + 016B4h], ecx
loc_7e8084:
mov ecx, dword ptr [esi + 016B4h]
cmp ecx, 0Ch
jle short loc_7e80f3
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 014h], ebx
lea eax, [edx - 4]
mov edx, eax
shl edx, cl
mov ecx, dword ptr [esi + 014h]
or word ptr [esi + 016B0h], dx
mov edx, dword ptr [esi + 8]
mov bl, byte ptr [esi + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [esi + 014h]
mov bl, byte ptr [esi + 016B1h]
inc edx
mov dword ptr [esi + 014h], edx
mov ecx, edx
mov edx, dword ptr [esi + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 016B4h]
inc ecx
mov dword ptr [esi + 014h], ecx
mov cl, 010h
mov ebx, dword ptr [esp + 014h]
sub cl, dl
shr ax, cl
add edx, -0Ch
mov dword ptr [esi + 016B4h], edx
mov word ptr [esi + 016B0h], ax
jmp short loc_7e810c
loc_7e80f3:
mov eax, dword ptr [esp + 01Ch]
add eax, -4
shl eax, cl
or word ptr [esi + 016B0h], ax
add ecx, 4
mov dword ptr [esi + 016B4h], ecx
loc_7e810c:
mov eax, dword ptr [esp + 01Ch]
xor edi, edi
test eax, eax
jle near ptr loc_7e81be
loc_7e811a:
mov ecx, dword ptr [esi + 016B4h]
xor eax, eax
cmp ecx, 0Dh
jle short loc_7e8190
xor edx, edx
mov dl, byte ptr [edi + unk_883864]
mov ax, word ptr [esi + edx*4 + 0A76h]
mov edx, eax
shl edx, cl
mov ecx, dword ptr [esi + 014h]
or word ptr [esi + 016B0h], dx
mov edx, dword ptr [esi + 8]
mov bl, byte ptr [esi + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [esi + 014h]
mov bl, byte ptr [esi + 016B1h]
inc edx
mov dword ptr [esi + 014h], edx
mov ecx, edx
mov edx, dword ptr [esi + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 016B4h]
inc ecx
mov dword ptr [esi + 014h], ecx
mov cl, 010h
mov ebx, dword ptr [esp + 018h]
sub cl, dl
shr ax, cl
add edx, -0Dh
mov dword ptr [esi + 016B4h], edx
mov word ptr [esi + 016B0h], ax
jmp short loc_7e81b1
loc_7e8190:
mov al, byte ptr [edi + unk_883864]
mov dx, word ptr [esi + eax*4 + 0A76h]
shl dx, cl
or word ptr [esi + 016B0h], dx
add ecx, 3
mov dword ptr [esi + 016B4h], ecx
loc_7e81b1:
mov eax, dword ptr [esp + 01Ch]
inc edi
cmp edi, eax
jl near ptr loc_7e811a
loc_7e81be:
dec ebx
lea edi, [esi + 08Ch]
push ebx
push edi
push esi
call near ptr sub_7e88a0
dec ebp
lea ebx, [esi + 0980h]
push ebp
push ebx
push esi
call near ptr sub_7e88a0
push ebx
push edi
push esi
call near ptr sub_7e8e70
add esp, 024h
xor ebx, ebx
loc_7e81e9:
lea eax, [esi + 08Ch]
mov ecx, 011Eh
loc_7e81f4:
mov word ptr [eax], bx
add eax, 4
dec ecx
jne short loc_7e81f4
lea eax, [esi + 0980h]
mov ecx, 01Eh
loc_7e8208:
mov word ptr [eax], bx
add eax, 4
dec ecx
jne short loc_7e8208
lea eax, [esi + 0A74h]
mov ecx, 013h
loc_7e821c:
mov word ptr [eax], bx
add eax, 4
dec ecx
jne short loc_7e821c
mov eax, dword ptr [esp + 020h]
mov word ptr [esi + 048Ch], 1
cmp eax, ebx
mov dword ptr [esi + 016A4h], ebx
mov dword ptr [esi + 016A0h], ebx
mov dword ptr [esi + 016A8h], ebx
mov dword ptr [esi + 01698h], ebx
je short loc_7e8257
push esi
call near ptr sub_7e9280
add esp, 4
loc_7e8257:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
