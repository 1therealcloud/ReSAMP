.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _strncat
public front_misaligned
public find_end_of_front_string_loop
public start_byte_3
public start_byte_2
public start_byte_1
public start_byte_0
public copy_start
public back_misaligned
public tail_loop_start
public tail_loop
public empty_counter
public finish1
public finish
public loc_82651a
public main_loop_1
public main_loop_entrance
public loc_82656a
public loc_82657a
.text segment byte public use32 'CODE'
_strncat:
mov ecx, dword ptr [esp + 0Ch]
push edi
test ecx, ecx
je near ptr finish
mov edi, dword ptr [esp + 8]
push esi
test edi, 3
push ebx
je short find_end_of_front_string_loop
front_misaligned:
mov al, byte ptr [edi]
add edi, 1
test al, al
je short start_byte_3
test edi, 3
jne short front_misaligned
find_end_of_front_string_loop:
mov eax, dword ptr [edi]
mov edx, 07EFEFEFFh
add edx, eax
xor eax, 0FFFFFFFFh
xor eax, edx
add edi, 4
test eax, 081010100h
je short find_end_of_front_string_loop
mov eax, dword ptr [edi - 4]
test al, al
je short start_byte_0
test ah, ah
je short start_byte_1
test eax, 0FF0000h
je short start_byte_2
test eax, 0FF000000h
jne short find_end_of_front_string_loop
start_byte_3:
sub edi, 1
jmp short copy_start
start_byte_2:
sub edi, 2
jmp short copy_start
start_byte_1:
sub edi, 3
jmp short copy_start
start_byte_0:
sub edi, 4
copy_start:
mov esi, dword ptr [esp + 014h]
test esi, 3
jne short back_misaligned
mov ebx, ecx
shr ecx, 2
jne short main_loop_entrance
jmp short tail_loop_start
back_misaligned:
mov dl, byte ptr [esi]
add esi, 1
test dl, dl
je short loc_82651a
mov byte ptr [edi], dl
add edi, 1
sub ecx, 1
je short empty_counter
test esi, 3
jne short back_misaligned
mov ebx, ecx
shr ecx, 2
jne short main_loop_entrance
tail_loop_start:
mov ecx, ebx
and ecx, 3
je short empty_counter
tail_loop:
mov dl, byte ptr [esi]
add esi, 1
mov byte ptr [edi], dl
add edi, 1
test dl, dl
je short finish1
sub ecx, 1
jne short tail_loop
empty_counter:
mov byte ptr [edi], cl
finish1:
pop ebx
pop esi
finish:
mov eax, dword ptr [esp + 8]
pop edi
ret
loc_82651a:
mov byte ptr [edi], dl
mov eax, dword ptr [esp + 010h]
pop ebx
pop esi
pop edi
ret
main_loop_1:
mov dword ptr [edi], edx
add edi, 4
sub ecx, 1
je short tail_loop_start
main_loop_entrance:
mov edx, 07EFEFEFFh
mov eax, dword ptr [esi]
add edx, eax
xor eax, 0FFFFFFFFh
xor eax, edx
mov edx, dword ptr [esi]
add esi, 4
test eax, 081010100h
je short main_loop_1
test dl, dl
je short loc_82651a
test dh, dh
je short loc_82657a
test edx, 0FF0000h
je short loc_82656a
test edx, 0FF000000h
jne short main_loop_1
mov dword ptr [edi], edx
mov eax, dword ptr [esp + 010h]
pop ebx
pop esi
pop edi
ret
loc_82656a:
mov word ptr [edi], dx
xor edx, edx
mov eax, dword ptr [esp + 010h]
mov byte ptr [edi + 2], dl
pop ebx
pop esi
pop edi
ret
loc_82657a:
mov word ptr [edi], dx
mov eax, dword ptr [esp + 010h]
pop ebx
pop esi
pop edi
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
