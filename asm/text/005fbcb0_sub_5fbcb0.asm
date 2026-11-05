.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5fa130:near
extern sub_5fa820:near
extern sub_5fb590:near
public sub_5fbcb0
public loc_5fbce3
public loc_5fbcf9
public loc_5fbd0e
.text segment byte public use32 'CODE'
sub_5fbcb0:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 014h]
movsx ecx, word ptr [ecx + 0Eh]
xor eax, eax
sub ecx, 05DEh
je short loc_5fbcf9
sub ecx, 3
je short loc_5fbce3
sub ecx, 0Ah
jne short loc_5fbd0e
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
push eax
push edx
push ecx
call near ptr sub_5fa820
add esp, 0Ch
ret
loc_5fbce3:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
push 0
push eax
push edx
push ecx
call near ptr sub_5fa130
add esp, 010h
ret
loc_5fbcf9:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
push 0
push eax
push edx
push ecx
call near ptr sub_5fb590
add esp, 010h
loc_5fbd0e:
ret
db 090h
.text ends
end
