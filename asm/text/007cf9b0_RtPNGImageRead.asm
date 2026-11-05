.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PNGFree:near
extern PNGMalloc:near
extern PNGRead:near
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwImageCreateiii:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z17RwImageFreePixelsP7RwImage:near
extern _Z21RwImageAllocatePixelsP7RwImage:near
extern _Z8_rwerroriz:near
extern __setjmp3:near
extern a1_0_12:byte
extern png_create_info_struct:near
extern png_create_read_struct_2:near
extern sub_7d1340:near
extern sub_7d13e0:near
extern sub_7d3ab0:near
extern sub_7d4380:near
extern sub_7d43e0:near
extern sub_7d4660:near
extern sub_7d4b80:near
extern sub_7d5190:near
extern sub_7d5440:near
extern sub_7d5530:near
extern sub_7d5790:near
extern sub_7d6000:near
extern sub_7d6020:near
extern sub_7da870:near
public RtPNGImageRead
public loc_7cfa2a
public loc_7cfa5e
public loc_7cfa88
public loc_7cfab5
public loc_7cfb16
public loc_7cfb3a
public loc_7cfb57
public loc_7cfb6c
public loc_7cfb88
public loc_7cfb8f
public loc_7cfbd3
public loc_7cfc27
public loc_7cfc32
public loc_7cfc43
public loc_7cfc53
public loc_7cfc71
public loc_7cfc85
public loc_7cfcbf
public loc_7cfcce
public loc_7cfceb
public loc_7cfd2c
public loc_7cfd39
public loc_7cfd83
public loc_7cfd96
public loc_7cfdb6
public loc_7cfdc0
.text segment byte public use32 'CODE'
RtPNGImageRead:
push ebp
mov ebp, esp
sub esp, 044h
mov eax, dword ptr [ebp + 8]
push ebx
push esi
push edi
xor edi, edi
cmp eax, edi
db 0Fh,084h,0D0h,03h,00h,00h ; je 0x7cfd96
push eax
push 1
push 2
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov esi, eax
add esp, 0Ch
cmp esi, edi
db 0Fh,084h,0D9h,03h,00h,00h ; je 0x7cfdb6
push offset PNGFree
push offset PNGMalloc
mov dword ptr [ebp - 010h], edi
push edi
mov dword ptr [ebp - 8], edi
push edi
mov dword ptr [ebp - 4], edi
push edi
mov dword ptr [ebp - 0Ch], edi
push edi
mov dword ptr [ebp - 020h], edi
push offset a1_0_12
mov dword ptr [ebp - 018h], esi
mov dword ptr [ebp - 014h], edi
call near ptr png_create_read_struct_2
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
add esp, 01Ch
cmp eax, edi
jne short loc_7cfa2a
push edi
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7cfa2a:
mov eax, dword ptr [ebp - 4]
push eax
call near ptr png_create_info_struct
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
add esp, 4
cmp eax, edi
push edi
jne short loc_7cfa5e
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
push edi
lea ecx, [ebp - 4]
push edi
push ecx
call near ptr sub_7d4660
add esp, 014h
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7cfa5e:
mov edx, dword ptr [ebp - 4]
push edx
call near ptr __setjmp3
add esp, 8
test eax, eax
je short loc_7cfab5
cmp dword ptr [ebp - 010h], edi
je short loc_7cfa88
mov eax, dword ptr [ebp - 010h]
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr [ebp - 010h], edi
loc_7cfa88:
mov ecx, dword ptr [ebp - 018h]
push edi
push ecx
call near ptr _Z13RwStreamCloseP8RwStreamPv
lea edx, [ebp - 8]
push edi
lea eax, [ebp - 4]
push edx
push eax
mov dword ptr [ebp - 018h], edi
call near ptr sub_7d4660
add esp, 014h
mov dword ptr [ebp - 4], edi
mov dword ptr [ebp - 8], edi
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7cfab5:
mov esi, dword ptr [ebp - 018h]
mov ecx, dword ptr [ebp - 4]
push offset PNGRead
push esi
push ecx
call near ptr sub_7da870
mov edx, dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 4]
push edx
push eax
call near ptr sub_7d3ab0
push edi
lea ecx, [ebp - 040h]
push edi
lea edx, [ebp - 030h]
push ecx
lea eax, [ebp - 01Ch]
push edx
lea ecx, [ebp - 014h]
push eax
mov eax, dword ptr [ebp - 8]
lea edx, [ebp - 020h]
push ecx
mov ecx, dword ptr [ebp - 4]
push edx
push eax
push ecx
call near ptr sub_7d5190
mov edx, dword ptr [ebp - 4]
push edx
call near ptr sub_7d5790
mov eax, dword ptr [ebp - 030h]
add esp, 03Ch
cmp eax, 6
db 0Fh,087h,080h,00h,00h,00h ; ja 0x7cfb8f
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7cfdc0]
dd offset loc_7cfdc0
loc_7cfb16:
mov ecx, dword ptr [ebp - 01Ch]
mov eax, 8
cmp ecx, eax
mov dword ptr [ebp - 0Ch], eax
jge short loc_7cfb8f
mov eax, dword ptr [ebp - 4]
push eax
call near ptr sub_7d1340
add esp, 4
mov dword ptr [ebp - 0Ch], 4
jmp short loc_7cfb8f
loc_7cfb3a:
mov ecx, dword ptr [ebp - 01Ch]
mov eax, 8
cmp ecx, eax
mov dword ptr [ebp - 0Ch], eax
jge short loc_7cfb8f
mov ecx, dword ptr [ebp - 4]
push ecx
call near ptr sub_7d6000
add esp, 4
jmp short loc_7cfb8f
loc_7cfb57:
mov dword ptr [ebp - 0Ch], 020h
mov edx, dword ptr [ebp - 4]
push edx
call near ptr sub_7d6020
add esp, 4
jmp short loc_7cfb8f
loc_7cfb6c:
mov dword ptr [ebp - 0Ch], 020h
mov eax, dword ptr [ebp - 4]
push 1
push 0FFh
push eax
call near ptr sub_7d13e0
add esp, 0Ch
jmp short loc_7cfb8f
loc_7cfb88:
mov dword ptr [ebp - 0Ch], 020h
loc_7cfb8f:
mov ecx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 020h]
push ecx
push edx
push eax
call near ptr _Z13RwImageCreateiii
mov ebx, eax
add esp, 0Ch
cmp ebx, edi
je near ptr loc_7cfd83
push ebx
call near ptr _Z21RwImageAllocatePixelsP7RwImage
add esp, 4
test eax, eax
jne short loc_7cfbd3
push ebx
call near ptr _Z14RwImageDestroyP7RwImage
push edi
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7cfbd3:
mov eax, dword ptr [ebp - 014h]
mov ecx, dword ptr [ebx + 018h]
mov edx, dword ptr ds:[_RwEngineInstance]
mov edi, dword ptr [ebx + 014h]
mov esi, dword ptr [ebx + 010h]
push 03010Dh
shl eax, 2
push eax
mov dword ptr [ebp - 028h], ecx
call dword ptr [edx + 0134h]
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
add esp, 8
test eax, eax
jne short loc_7cfc27
push ebx
call near ptr _Z17RwImageFreePixelsP7RwImage
push ebx
call near ptr _Z14RwImageDestroyP7RwImage
mov eax, dword ptr [ebp - 018h]
push 0
push eax
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 010h
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7cfc27:
mov ecx, dword ptr [ebp - 014h]
xor eax, eax
test ecx, ecx
jle short loc_7cfc43
mov ecx, edi
loc_7cfc32:
mov edx, dword ptr [ebp - 010h]
inc eax
mov dword ptr [edx + eax*4 - 4], ecx
mov edx, dword ptr [ebp - 014h]
add ecx, esi
cmp eax, edx
jl short loc_7cfc32
loc_7cfc43:
cmp dword ptr [ebp - 0Ch], 4
je short loc_7cfc53
cmp dword ptr [ebp - 0Ch], 8
jne near ptr loc_7cfd39
loc_7cfc53:
mov edi, dword ptr [ebp - 028h]
test edi, edi
je near ptr loc_7cfd39
mov cl, byte ptr [ebp - 0Ch]
mov esi, 1
shl esi, cl
xor eax, eax
test esi, esi
jle short loc_7cfc85
lea ecx, [edi + 1]
loc_7cfc71:
mov byte ptr [ecx + 1], al
mov byte ptr [ecx], al
mov byte ptr [ecx - 1], al
mov byte ptr [ecx + 2], 0FFh
inc eax
add ecx, 4
cmp eax, esi
jl short loc_7cfc71
loc_7cfc85:
mov eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
push 8
push eax
push ecx
call near ptr sub_7d4b80
add esp, 0Ch
test eax, eax
je short loc_7cfceb
mov ecx, dword ptr [ebp - 8]
lea edx, [ebp - 024h]
lea eax, [ebp - 034h]
push edx
mov edx, dword ptr [ebp - 4]
push eax
push ecx
push edx
call near ptr sub_7d5440
mov edx, dword ptr [ebp - 024h]
add esp, 010h
cmp esi, edx
jge short loc_7cfcbf
mov edx, esi
mov dword ptr [ebp - 024h], edx
loc_7cfcbf:
test edx, edx
jle short loc_7cfceb
mov eax, dword ptr [ebp - 034h]
lea ecx, [edi + 2]
add eax, 2
mov esi, edx
loc_7cfcce:
mov dl, byte ptr [eax - 2]
add eax, 3
mov byte ptr [ecx - 2], dl
mov dl, byte ptr [eax - 4]
mov byte ptr [ecx - 1], dl
mov dl, byte ptr [eax - 3]
mov byte ptr [ecx], dl
add ecx, 4
dec esi
jne short loc_7cfcce
mov edi, dword ptr [ebp - 028h]
loc_7cfceb:
mov eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
push 010h
push eax
push ecx
call near ptr sub_7d4b80
add esp, 0Ch
test eax, eax
je short loc_7cfd39
lea edx, [ebp - 044h]
lea eax, [ebp - 038h]
push edx
mov edx, dword ptr [ebp - 8]
lea ecx, [ebp - 03Ch]
push eax
mov eax, dword ptr [ebp - 4]
push ecx
push edx
push eax
call near ptr sub_7d5530
mov esi, dword ptr [ebp - 038h]
add esp, 014h
xor eax, eax
test esi, esi
jle short loc_7cfd39
lea ecx, [edi + 3]
mov edi, dword ptr [ebp - 03Ch]
loc_7cfd2c:
mov dl, byte ptr [edi + eax*1]
inc eax
mov byte ptr [ecx], dl
add ecx, 4
cmp eax, esi
jl short loc_7cfd2c
loc_7cfd39:
mov eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 4]
push eax
push ecx
call near ptr sub_7d4380
mov edx, dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 4]
push edx
push eax
call near ptr sub_7d43e0
xor esi, esi
lea ecx, [ebp - 8]
push esi
lea edx, [ebp - 4]
push ecx
push edx
call near ptr sub_7d4660
mov dword ptr [ebp - 4], esi
mov dword ptr [ebp - 8], esi
mov eax, dword ptr [ebp - 010h]
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 020h
mov dword ptr [ebp - 010h], esi
mov esi, dword ptr [ebp - 018h]
xor edi, edi
loc_7cfd83:
push edi
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
mov eax, ebx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7cfd96:
push 080000016h
mov dword ptr [ebp - 02Ch], 010Dh
call near ptr _Z8_rwerroriz
lea ecx, [ebp - 02Ch]
mov dword ptr [ebp - 028h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7cfdb6:
pop edi
pop esi
xor eax, eax
pop ebx
mov esp, ebp
pop ebp
ret
nop
loc_7cfdc0:
dd offset loc_7cfb3a
dd offset loc_7cfb8f
dd offset loc_7cfb6c
dd offset loc_7cfb16
dd offset loc_7cfb57
dd offset loc_7cfb8f
dd offset loc_7cfb88
nop
nop
nop
nop
.text ends
end
