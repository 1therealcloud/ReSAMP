.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZNK14CDamageManager13GetDoorStatusE6eDoors:near
extern _ZNK14CDamageManager14GetPanelStatusEi:near
extern _ZNK14CDamageManager14GetWheelStatusEi:near
extern unk_a97258:byte
extern unk_a97274:byte
extern unk_a97292:byte
public _ZN9CShopping16StoreVehicleModsEv
public loc_49b2a0
public loc_49b2d3
public loc_49b2ea
public loc_49b2fb
public loc_49b30c
public loc_49b31d
public loc_49b32e
public loc_49b33f
public loc_49b350
public loc_49b361
public loc_49b372
public loc_49b375
public loc_49b381
public loc_49b384
public loc_49b3a8
.text segment byte public use32 'CODE'
_ZN9CShopping16StoreVehicleModsEv:
push edi
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov edi, eax
add esp, 8
mov eax, offset unk_a97274
lea ecx, [edi + 043Ah]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_49b2a0:
mov dx, word ptr [ecx]
mov word ptr [eax], dx
add eax, 2
add ecx, 2
cmp eax, offset unk_a97292
jl short loc_49b2a0
mov eax, dword ptr [edi + 0590h]
test eax, eax
db 0Fh,085h,0C0h,00h,00h,00h ; jne 0x49b381
push ebx
push ebp
push esi
mov esi, offset unk_a97258
mov ebx, 0FFFFFFFEh
mov ebp, 019h
loc_49b2d3:
cmp ebx, 0Fh
db 0Fh,087h,096h,00h,00h,00h ; ja 0x49b372
db 0Fh,0B6h,083h ; movzx eax, byte ptr [ebx + 0x49b3a8]
dd offset loc_49b3a8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x49b384]
dd offset loc_49b384
loc_49b2ea:
push 0
lea ecx, [edi + 05A0h]
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
mov byte ptr [esi], al
jmp short loc_49b375
loc_49b2fb:
push 1
lea ecx, [edi + 05A0h]
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
mov byte ptr [esi], al
jmp short loc_49b375
loc_49b30c:
push 2
lea ecx, [edi + 05A0h]
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
mov byte ptr [esi], al
jmp short loc_49b375
loc_49b31d:
push 3
lea ecx, [edi + 05A0h]
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
mov byte ptr [esi], al
jmp short loc_49b375
loc_49b32e:
push 5
lea ecx, [edi + 05A0h]
call near ptr _ZNK14CDamageManager14GetPanelStatusEi
mov byte ptr [esi], al
jmp short loc_49b375
loc_49b33f:
push 6
lea ecx, [edi + 05A0h]
call near ptr _ZNK14CDamageManager14GetPanelStatusEi
mov byte ptr [esi], al
jmp short loc_49b375
loc_49b350:
push 0
lea ecx, [edi + 05A0h]
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
mov byte ptr [esi], al
jmp short loc_49b375
loc_49b361:
push 1
lea ecx, [edi + 05A0h]
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
mov byte ptr [esi], al
jmp short loc_49b375
loc_49b372:
mov byte ptr [esi], 0
loc_49b375:
inc ebx
inc esi
dec ebp
db 0Fh,085h,055h,0FFh,0FFh,0FFh ; jne 0x49b2d3
pop esi
pop ebp
pop ebx
loc_49b381:
pop edi
ret
nop
loc_49b384:
dd offset loc_49b30c
dd offset loc_49b31d
dd offset loc_49b2ea
dd offset loc_49b2fb
dd offset loc_49b32e
dd offset loc_49b33f
dd offset loc_49b350
dd offset loc_49b361
dd offset loc_49b372
loc_49b3a8:
db 00h,08h,01h,02h,08h,03h,08h,08h,08h,08h,04h,05h,08h,08h,06h,07h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
