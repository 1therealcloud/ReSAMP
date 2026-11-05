.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ___ascii_strnicmp
public lupe
public skip1
public skip2
public eject
public differ
public toend_0
.text segment byte public use32 'CODE'
___ascii_strnicmp:
push ebp
mov ebp, esp
push edi
push esi
push ebx
mov ecx, dword ptr [ebp + 010h]
or ecx, ecx
je short toend_0
mov esi, dword ptr [ebp + 8]
mov edi, dword ptr [ebp + 0Ch]
mov bh, 041h
mov bl, 05Ah
mov dh, 020h
db 08Dh,049h,00h ; lea ecx, [ecx]
lupe:
mov ah, byte ptr [esi]
or ah, ah
mov al, byte ptr [edi]
je short eject
or al, al
je short eject
add esi, 1
add edi, 1
cmp ah, bh
jb short skip1
cmp ah, bl
ja short skip1
add ah, dh
skip1:
cmp al, bh
jb short skip2
cmp al, bl
ja short skip2
add al, dh
skip2:
cmp ah, al
jne short differ
sub ecx, 1
jne short lupe
eject:
xor ecx, ecx
cmp ah, al
je short toend_0
differ:
mov ecx, 0FFFFFFFFh
jb short toend_0
neg ecx
toend_0:
mov eax, ecx
pop ebx
pop esi
pop edi
leave
ret
.text ends
end
