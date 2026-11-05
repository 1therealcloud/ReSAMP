.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _memset
public adjust_loop
public dwords
public main_loop_tail
public tail
public finish_0
public toend
.text segment byte public use32 'CODE'
_memset:
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 4]
test edx, edx
je short toend
xor eax, eax
mov al, byte ptr [esp + 8]
push edi
mov edi, ecx
cmp edx, 4
jb short tail
neg ecx
and ecx, 3
je short dwords
sub edx, ecx
adjust_loop:
mov byte ptr [edi], al
add edi, 1
sub ecx, 1
jne short adjust_loop
dwords:
mov ecx, eax
shl eax, 8
add eax, ecx
mov ecx, eax
shl eax, 010h
add eax, ecx
mov ecx, edx
and edx, 3
shr ecx, 2
je short tail
rep stosd
main_loop_tail:
test edx, edx
je short finish_0
tail:
mov byte ptr [edi], al
add edi, 1
sub edx, 1
jne short tail
finish_0:
mov eax, dword ptr [esp + 8]
pop edi
ret
toend:
mov eax, dword ptr [esp + 4]
ret
.text ends
end
