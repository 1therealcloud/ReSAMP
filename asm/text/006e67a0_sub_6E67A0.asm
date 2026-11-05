.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_6e67a0:near
public _sub_6E67A0
public loc_6e684e
public loc_6e685f
.text segment byte public use32 'CODE'
_sub_6E67A0:
push -1
push offset _eh_handler_6e67a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 068h
mov eax, dword ptr ds:[Camera]
fld dword ptr [eax + 080h]
add eax, 020h
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [eax + 064h]
push 0
fstp dword ptr [esp + 8]
push eax
lea ecx, [esp + 028h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov eax, dword ptr [esp + 078h]
push eax
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 01Ch]
push edx
mov dword ptr [esp + 07Ch], 0
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 014h], ecx
add esp, 0Ch
lea ecx, [esp + 020h]
mov dword ptr [esp + 0Ch], edx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 070h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsub dword ptr [esp + 07Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_6e685f
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 5
jnp short loc_6e684e
mov al, byte ptr [esp + 080h]
test al, al
jne short loc_6e685f
loc_6e684e:
mov al, 1
mov ecx, dword ptr [esp + 068h]
mov dword ptr fs:[0], ecx
add esp, 074h
ret
loc_6e685f:
mov ecx, dword ptr [esp + 068h]
xor al, al
mov dword ptr fs:[0], ecx
add esp, 074h
ret
.text ends
end
