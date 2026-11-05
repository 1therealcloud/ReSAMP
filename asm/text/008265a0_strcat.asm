.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _strcat
public dest_misaligned
public find_end_of_dest_string_loop
public start_byte_3_0
public start_byte_2_0
public start_byte_1_0
public start_byte_0_0
public copy_start_0
public src_misaligned
public main_loop_2
public main_loop_entrance_0
public loc_826662
public loc_82666a
public loc_826677
public loc_826680
.text segment byte public use32 'CODE'
_strcat:
mov ecx, dword ptr [esp + 4]
push edi
test ecx, 3
je short find_end_of_dest_string_loop
dest_misaligned:
mov al, byte ptr [ecx]
add ecx, 1
test al, al
je short start_byte_3_0
test ecx, 3
jne short dest_misaligned
mov edi, edi
find_end_of_dest_string_loop:
mov eax, dword ptr [ecx]
mov edx, 07EFEFEFFh
add edx, eax
xor eax, 0FFFFFFFFh
xor eax, edx
add ecx, 4
test eax, 081010100h
je short find_end_of_dest_string_loop
mov eax, dword ptr [ecx - 4]
test al, al
je short start_byte_0_0
test ah, ah
je short start_byte_1_0
test eax, 0FF0000h
je short start_byte_2_0
test eax, 0FF000000h
je short start_byte_3_0
jmp short find_end_of_dest_string_loop
start_byte_3_0:
lea edi, [ecx - 1]
jmp short copy_start_0
start_byte_2_0:
lea edi, [ecx - 2]
jmp short copy_start_0
start_byte_1_0:
lea edi, [ecx - 3]
jmp short copy_start_0
start_byte_0_0:
lea edi, [ecx - 4]
copy_start_0:
mov ecx, dword ptr [esp + 0Ch]
test ecx, 3
je short main_loop_entrance_0
src_misaligned:
mov dl, byte ptr [ecx]
add ecx, 1
test dl, dl
je short loc_826680
mov byte ptr [edi], dl
add edi, 1
test ecx, 3
jne short src_misaligned
jmp short main_loop_entrance_0
main_loop_2:
mov dword ptr [edi], edx
add edi, 4
main_loop_entrance_0:
mov edx, 07EFEFEFFh
mov eax, dword ptr [ecx]
add edx, eax
xor eax, 0FFFFFFFFh
xor eax, edx
mov edx, dword ptr [ecx]
add ecx, 4
test eax, 081010100h
je short main_loop_2
test dl, dl
je short loc_826680
test dh, dh
je short loc_826677
test edx, 0FF0000h
je short loc_82666a
test edx, 0FF000000h
je short loc_826662
jmp short main_loop_2
loc_826662:
mov dword ptr [edi], edx
mov eax, dword ptr [esp + 8]
pop edi
ret
loc_82666a:
mov word ptr [edi], dx
mov eax, dword ptr [esp + 8]
mov byte ptr [edi + 2], 0
pop edi
ret
loc_826677:
mov word ptr [edi], dx
mov eax, dword ptr [esp + 8]
pop edi
ret
loc_826680:
mov byte ptr [edi], dl
mov eax, dword ptr [esp + 8]
pop edi
ret
.text ends
end
