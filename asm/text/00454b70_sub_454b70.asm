.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad6GetPadEi:near
public sub_454b70
public loc_454b80
public loc_454bb4
public loc_454bbc
public loc_454bc4
public loc_454bc9
public loc_454bcc
.text segment byte public use32 'CODE'
sub_454b70:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, edi
lea edx, [eax + 1]
jmp short loc_454b80
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_454b80:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_454b80
sub eax, edx
mov esi, eax
cmp esi, 2
db 07Eh,039h ; jle 0x454bc9
cmp byte ptr [esi + edi*1 - 2], 05Fh
db 075h,032h ; jne 0x454bc9
push 0
call near ptr _ZN4CPad6GetPadEi
movzx eax, word ptr [eax + 010Ah]
add esp, 4
cmp eax, 3
db 077h,01Ch ; ja 0x454bc9
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x454bcc]
dd offset loc_454bcc
loc_454bb4:
mov byte ptr [esi + edi*1 - 1], 04Ch
pop edi
pop esi
ret
loc_454bbc:
mov byte ptr [esi + edi*1 - 1], 054h
pop edi
pop esi
ret
loc_454bc4:
mov byte ptr [esi + edi*1 - 1], 043h
loc_454bc9:
pop edi
pop esi
ret
loc_454bcc:
dd offset loc_454bb4
dd offset loc_454bb4
dd offset loc_454bbc
dd offset loc_454bc4
nop
nop
nop
nop
.text ends
end
