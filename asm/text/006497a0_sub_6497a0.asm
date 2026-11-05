.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed3SayEtjfhhh:near
extern sub_4f4f00:near
public sub_6497a0
public loc_6497d7
.text segment byte public use32 'CODE'
sub_6497a0:
mov ecx, dword ptr [esp + 8]
add ecx, 0138h
call near ptr sub_4f4f00
test ax, ax
push 0
push 0
push 0
push 03F800000h
jne short loc_6497d7
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 014h]
push eax
push 076h
call near ptr _ZN4CPed3SayEtjfhhh
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
setne al
ret
loc_6497d7:
mov ecx, dword ptr [esp + 01Ch]
push ecx
mov ecx, dword ptr [esp + 018h]
push 077h
call near ptr _ZN4CPed3SayEtjfhhh
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
setne al
ret
db 090h
.text ends
end
