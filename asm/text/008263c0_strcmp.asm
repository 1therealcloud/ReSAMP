.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _strcmp
public dodwords
public doneeq
public donene
public dopartial
public doword
.text segment byte public use32 'CODE'
_strcmp:
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
test edx, 3
jne short dopartial
dodwords:
mov eax, dword ptr [edx]
cmp al, byte ptr [ecx]
jne short donene
or al, al
je short doneeq
cmp ah, byte ptr [ecx + 1]
jne short donene
or ah, ah
je short doneeq
shr eax, 010h
cmp al, byte ptr [ecx + 2]
jne short donene
or al, al
je short doneeq
cmp ah, byte ptr [ecx + 3]
jne short donene
add ecx, 4
add edx, 4
or ah, ah
jne short dodwords
mov edi, edi
doneeq:
xor eax, eax
ret
nop
donene:
sbb eax, eax
shl eax, 1
add eax, 1
ret
dopartial:
test edx, 1
je short doword
mov al, byte ptr [edx]
add edx, 1
cmp al, byte ptr [ecx]
jne short donene
add ecx, 1
or al, al
je short doneeq
test edx, 2
je short dodwords
doword:
mov ax, word ptr [edx]
add edx, 2
cmp al, byte ptr [ecx]
jne short donene
or al, al
je short doneeq
cmp ah, byte ptr [ecx + 1]
jne short donene
or ah, ah
je short doneeq
add ecx, 2
jmp short dodwords
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
