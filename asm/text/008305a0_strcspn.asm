.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _strcspn
public listnext
public listdone
public dstnext
public dstdone
.text segment byte public use32 'CODE'
_strcspn:
push ebp
mov ebp, esp
push esi
xor eax, eax
push eax
push eax
push eax
push eax
push eax
push eax
push eax
push eax
mov edx, dword ptr [ebp + 0Ch]
db 08Dh,049h,00h ; lea ecx, [ecx]
listnext:
mov al, byte ptr [edx]
or al, al
je short listdone
add edx, 1
bts dword ptr [esp], eax
jmp short listnext
listdone:
mov esi, dword ptr [ebp + 8]
or ecx, 0FFFFFFFFh
db 08Dh,049h,00h ; lea ecx, [ecx]
dstnext:
add ecx, 1
mov al, byte ptr [esi]
or al, al
je short dstdone
add esi, 1
bt dword ptr [esp], eax
jae short dstnext
dstdone:
mov eax, ecx
add esp, 020h
pop esi
leave
ret
.text ends
end
