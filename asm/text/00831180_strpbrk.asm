.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _strpbrk
public listnext_0
public listdone_0
public dstnext_0
public dstdone_0
.text segment byte public use32 'CODE'
_strpbrk:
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
listnext_0:
mov al, byte ptr [edx]
or al, al
je short listdone_0
add edx, 1
bts dword ptr [esp], eax
jmp short listnext_0
listdone_0:
mov esi, dword ptr [ebp + 8]
mov edi, edi
dstnext_0:
mov al, byte ptr [esi]
or al, al
je short dstdone_0
add esi, 1
bt dword ptr [esp], eax
jae short dstnext_0
lea eax, [esi - 1]
dstdone_0:
add esp, 020h
pop esi
leave
ret
.text ends
end
