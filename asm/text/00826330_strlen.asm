.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _strlen
public str_misaligned_0
public main_loop_0
public loc_826393
public loc_82639d
public loc_8263a7
public loc_8263b1
.text segment byte public use32 'CODE'
_strlen:
mov ecx, dword ptr [esp + 4]
test ecx, 3
je short main_loop_0
str_misaligned_0:
mov al, byte ptr [ecx]
add ecx, 1
test al, al
je short loc_826393
test ecx, 3
jne short str_misaligned_0
db 05h,00h,00h,00h,00h ; add eax, 0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
main_loop_0:
mov eax, dword ptr [ecx]
mov edx, 07EFEFEFFh
add edx, eax
xor eax, 0FFFFFFFFh
xor eax, edx
add ecx, 4
test eax, 081010100h
je short main_loop_0
mov eax, dword ptr [ecx - 4]
test al, al
je short loc_8263b1
test ah, ah
je short loc_8263a7
test eax, 0FF0000h
je short loc_82639d
test eax, 0FF000000h
je short loc_826393
jmp short main_loop_0
loc_826393:
lea eax, [ecx - 1]
mov ecx, dword ptr [esp + 4]
sub eax, ecx
ret
loc_82639d:
lea eax, [ecx - 2]
mov ecx, dword ptr [esp + 4]
sub eax, ecx
ret
loc_8263a7:
lea eax, [ecx - 3]
mov ecx, dword ptr [esp + 4]
sub eax, ecx
ret
loc_8263b1:
lea eax, [ecx - 4]
mov ecx, dword ptr [esp + 4]
sub eax, ecx
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
