.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed3SayEtjfhhh:near
extern sub_4f4f00:near
public sub_6497f0
public loc_64982c
public loc_649873
public loc_64988c
.text segment byte public use32 'CODE'
sub_6497f0:
push esi
mov esi, dword ptr [esp + 010h]
add esi, 0138h
mov ecx, esi
call near ptr sub_4f4f00
db 066h,03Dh,01h,00h ; cmp ax, 1
jne short loc_64982c
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 8]
push 0
push 0
push 0
push 03F800000h
push eax
push 079h
call near ptr _ZN4CPed3SayEtjfhhh
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
setne al
pop esi
ret
loc_64982c:
mov ecx, esi
call near ptr sub_4f4f00
test ax, ax
jne short loc_64988c
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx + 0294h]
add ecx, 0294h
call dword ptr [edx + 01Ch]
test al, al
push 0
push 0
push 0
push 03F800000h
je short loc_649873
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 018h]
push eax
push 07Ah
call near ptr _ZN4CPed3SayEtjfhhh
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
setne al
pop esi
ret
loc_649873:
mov ecx, dword ptr [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 01Ch]
push 07Bh
call near ptr _ZN4CPed3SayEtjfhhh
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
setne al
pop esi
ret
loc_64988c:
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 8]
push 0
push 0
push 0
push 03F800000h
push edx
push 07Ch
call near ptr _ZN4CPed3SayEtjfhhh
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
setne al
pop esi
ret
.text ends
end
