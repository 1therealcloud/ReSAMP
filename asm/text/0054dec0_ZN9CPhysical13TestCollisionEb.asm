.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN9CPhysical10ApplySpeedEv:near
extern _ZN9CPhysical14CheckCollisionEv:near
extern _eh_handler_54dec0:near
public _ZN9CPhysical13TestCollisionEb
public loc_54df33
public loc_54df42
public loc_54df86
.text segment byte public use32 'CODE'
_ZN9CPhysical13TestCollisionEb:
push -1
push offset _eh_handler_54dec0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 04Ch
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esp + 010h]
call near ptr _ZN7CMatrixC2ERKS_
mov eax, dword ptr [esi + 040h]
mov bl, byte ptr [esi + 01Ch]
mov ecx, dword ptr [esi + 01Ch]
or eax, 011000h
mov dword ptr [esi + 040h], eax
mov al, byte ptr [esi + 036h]
and ecx, 0FFFFFFFEh
and al, 7
and bl, 1
cmp al, 3
mov dword ptr [esp + 05Ch], 0
mov dword ptr [esi + 01Ch], ecx
mov byte ptr [esp + 0Bh], 0
jne short loc_54df33
mov eax, dword ptr [esi + 0474h]
test ah, ah
jns short loc_54df33
and eax, 0FFFF7FFFh
mov byte ptr [esp + 0Bh], 1
mov dword ptr [esi + 0474h], eax
loc_54df33:
mov al, byte ptr [esp + 064h]
test al, al
je short loc_54df42
mov ecx, esi
call near ptr _ZN9CPhysical10ApplySpeedEv
loc_54df42:
mov ecx, esi
call near ptr _ZN9CPhysical14CheckCollisionEv
mov byte ptr [esp + 064h], al
mov eax, dword ptr [esi + 01Ch]
xor ebx, eax
mov ecx, eax
mov eax, dword ptr [esi + 040h]
and ebx, 1
xor ecx, ebx
lea edx, [esp + 0Ch]
mov dword ptr [esi + 01Ch], ecx
mov ecx, dword ptr [esi + 014h]
and eax, 0FFFEEFFFh
push edx
mov dword ptr [esi + 040h], eax
call near ptr _ZN7CMatrixaSERKS_
mov al, byte ptr [esp + 0Bh]
test al, al
je short loc_54df86
or dword ptr [esi + 0474h], 08000h
loc_54df86:
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 05Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 054h]
mov al, byte ptr [esp + 064h]
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 058h
ret 4
db 090h,090h
.text ends
end
