.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__IsRoomForPedToLeaveCar:near
extern _ZN14CDamageManager13SetDoorStatusEij:near
extern _ZN4CPed11SetPedStateE9ePedState:near
extern _ZN8CVehicle20ClearGettingOutFlagsEh:near
extern _ZNK14CDamageManager13GetDoorStatusEi:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern dummy_63BAB0:near
extern sub_63ba00:near
extern sub_63bae0:near
extern sub_641530:near
extern sub_646cf0:near
extern sub_64ee10:near
extern sub_6d1bd0:near
public _ZN20CTaskComplexLeaveCar17CreateNextSubTaskEP4CPed
public loc_641a35
public loc_641a3f
public loc_641a68
public loc_641a87
public loc_641a9e
public loc_641ab8
public loc_641af5
public loc_641afb
public loc_641b48
public loc_641b52
public loc_641b68
public loc_641bad
public loc_641bde
public loc_641be8
public loc_641c23
public loc_641c55
public loc_641c70
public loc_641c89
public loc_641cc3
public loc_641cc6
public loc_641cf5
public loc_641d10
public loc_641d3a
public loc_641d56
public loc_641d70
public loc_641d8b
public loc_641db9
public loc_641e02
public loc_641e28
public loc_641e42
public loc_641e76
public loc_641ebe
public loc_641ef9
public loc_641f00
public loc_641f2f
public loc_641f49
public loc_641f68
public loc_641f6d
public loc_641f6f
public loc_641f7b
public loc_641f84
public loc_641f94
public loc_641fb0
.text segment byte public use32 'CODE'
_ZN20CTaskComplexLeaveCar17CreateNextSubTaskEP4CPed:
push ecx
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor ebx, ebx
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0329h
db 0Fh,08Fh,02Dh,03h,00h,00h ; jg 0x641d3a
je near ptr loc_641b68
cmp eax, 02CCh
jg short loc_641a87
je short loc_641a68
sub eax, 0CAh
db 0Fh,084h,0D2h,04h,00h,00h ; je 0x641ef9
sub eax, 4
je short loc_641a3f
sub eax, 6
db 0Fh,085h,046h,05h,00h,00h ; jne 0x641f7b
loc_641a35:
mov ecx, dword ptr [esp + 014h]
push ecx
db 0E9h,02Eh,05h,00h,00h ; jmp 0x641f6d
loc_641a3f:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
push eax
mov ecx, esi
db 0Fh,084h,01Ah,05h,00h,00h ; je 0x641f6f
push 0330h
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641a68:
cmp byte ptr [esi + 01Ah], bl
je short loc_641a35
mov eax, dword ptr [esp + 014h]
push eax
push 0D4h
mov ecx, esi
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641a87:
sub eax, 02CFh
je short loc_641ab8
sub eax, 057h
db 0Fh,085h,0E4h,04h,00h,00h ; jne 0x641f7b
mov dword ptr [esi + 024h], 0Fh
loc_641a9e:
mov edx, dword ptr [esp + 014h]
push edx
push 0330h
mov ecx, esi
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641ab8:
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
push edi
db 0Fh,084h,0A1h,04h,00h,00h ; je 0x641f6d
mov ecx, dword ptr [edi + 058Ch]
call near ptr sub_6d1bd0
test al, al
jne short loc_641afb
mov ecx, dword ptr [edi + 058Ch]
push edi
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
jne short loc_641afb
and dword ptr [edi + 046Ch], 0FFFFFEFFh
loc_641af5:
push edi
db 0E9h,072h,04h,00h,00h ; jmp 0x641f6d
loc_641afb:
push edi
mov ecx, esi
call near ptr dummy_63BAB0
mov edx, dword ptr [esi + 010h]
lea eax, [esp + 014h]
push eax
mov eax, dword ptr [esi + 0Ch]
lea ecx, [esp + 013h]
push ecx
push edx
push eax
mov byte ptr [esp + 01Fh], bl
mov byte ptr [esp + 024h], bl
call near ptr sub_646cf0
mov al, byte ptr [esi + 019h]
add esp, 010h
db 03Ah,0C3h ; cmp al, bl
jne short loc_641b52
cmp byte ptr [esp + 014h], bl
je short loc_641b48
push edi
push 032Ah
mov ecx, esi
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641b48:
db 03Ah,0C3h ; cmp al, bl
jne short loc_641b52
cmp byte ptr [esp + 0Fh], bl
jne short loc_641af5
loc_641b52:
push edi
push 0329h
mov ecx, esi
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641b68:
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx]
push ebx
call dword ptr [edx + 0E4h]
test al, al
db 0Fh,084h,094h,01h,00h,00h ; je 0x641d10
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
push ebx
push eax
push ecx
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
db 0Fh,085h,031h,01h,00h,00h ; jne 0x641cc6
mov eax, dword ptr [esi + 010h]
add eax, -8
xor edi, edi
cmp eax, 3
db 0Fh,087h,0E3h,00h,00h,00h ; ja 0x641c89
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x641f84]
dd offset loc_641f84
loc_641bad:
mov eax, dword ptr [esi + 0Ch]
cmp dword ptr [eax + 0590h], 9
je short loc_641bde
mov edx, dword ptr [eax + 0384h]
mov ecx, dword ptr [edx + 0CCh]
shr ecx, 9
test cl, 1
jne short loc_641bde
cmp dword ptr [eax + 0464h], ebx
jne short loc_641c23
test byte ptr [eax + 0486h], 4
jne short loc_641c23
loc_641bde:
mov edi, 8
jmp near ptr loc_641c89
loc_641be8:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0590h]
mov edi, 9
cmp ecx, edi
je near ptr loc_641c89
mov edx, dword ptr [eax + 0384h]
mov ecx, dword ptr [edx + 0CCh]
shr ecx, 9
test cl, 1
jne short loc_641c89
cmp dword ptr [eax + 046Ch], ebx
jne short loc_641c23
test byte ptr [eax + 0486h], 8
je short loc_641c89
loc_641c23:
mov edi, dword ptr [esp + 014h]
push edi
mov ecx, esi
call near ptr sub_63ba00
push ebx
mov ecx, edi
call near ptr _ZN4CPed11SetPedStateE9ePedState
push edi
mov ecx, esi
call near ptr sub_63bae0
push edi
push 032Fh
mov ecx, esi
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641c55:
mov eax, dword ptr [esi + 0Ch]
cmp dword ptr [eax + 0460h], ebx
jne short loc_641c23
test byte ptr [eax + 0486h], 1
jne short loc_641c23
mov edi, 0Ah
jmp short loc_641c89
loc_641c70:
mov eax, dword ptr [esi + 0Ch]
cmp dword ptr [eax + 0468h], ebx
jne short loc_641c23
test byte ptr [eax + 0486h], 2
jne short loc_641c23
mov edi, 0Bh
loc_641c89:
mov edx, dword ptr [esi + 0Ch]
push ebx
push edi
push edx
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je short loc_641c23
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0384h]
mov edx, dword ptr [ecx + 0CCh]
test dh, dh
jns short loc_641cc3
cmp dword ptr [eax + 0590h], ebx
jne short loc_641cc3
cmp dword ptr [eax + edi*4 + 0648h], ebx
je near ptr loc_641c23
loc_641cc3:
mov dword ptr [esi + 010h], edi
loc_641cc6:
mov edi, dword ptr [esp + 014h]
push edi
mov ecx, esi
call near ptr sub_63ba00
push ebx
mov ecx, edi
call near ptr _ZN4CPed11SetPedStateE9ePedState
cmp byte ptr [esi + 01Ah], bl
mov ecx, esi
push edi
je short loc_641cf5
push 0337h
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641cf5:
call near ptr sub_63bae0
push edi
push 032Dh
mov ecx, esi
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641d10:
mov edi, dword ptr [esp + 014h]
push edi
mov ecx, esi
call near ptr sub_63ba00
push ebx
mov ecx, edi
call near ptr _ZN4CPed11SetPedStateE9ePedState
push edi
push 032Eh
mov ecx, esi
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641d3a:
sub eax, 032Ah
cmp eax, 0Dh
db 0Fh,087h,033h,02h,00h,00h ; ja 0x641f7b
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x641fb0]
dd offset loc_641fb0
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x641f94]
dd offset loc_641f94
loc_641d56:
mov eax, dword ptr [esp + 014h]
push eax
push 0329h
mov ecx, esi
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641d70:
mov ecx, dword ptr [esi + 01Ch]
mov dword ptr [ecx + 014h], 2
cmp byte ptr [esi + 019h], bl
je short loc_641d8b
mov edx, dword ptr [esi + 0Ch]
cmp dword ptr [edx + 04F8h], 1
je short loc_641db9
loc_641d8b:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
push eax
push ecx
call near ptr sub_64ee10
add esp, 8
test al, al
je short loc_641db9
mov edx, dword ptr [esp + 014h]
push edx
push 0326h
mov ecx, esi
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641db9:
mov eax, dword ptr [esi + 0Ch]
cmp dword ptr [eax + 0590h], ebx
jne short loc_641e28
mov ecx, dword ptr [esi + 010h]
push ecx
push eax
call near ptr sub_64ee10
add esp, 8
test al, al
je short loc_641e28
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
push edx
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
test eax, eax
je short loc_641e02
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
push eax
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
cmp eax, 2
jne short loc_641e28
loc_641e02:
mov ecx, dword ptr [esi + 010h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
inc eax
push eax
push edx
add ecx, 05A0h
call near ptr _ZN14CDamageManager13SetDoorStatusEij
loc_641e28:
mov eax, dword ptr [esp + 014h]
push eax
push 0330h
mov ecx, esi
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641e42:
cmp byte ptr [esi + 01Ah], bl
je short loc_641e76
mov ecx, dword ptr [esp + 014h]
push ecx
push 0D4h
mov ecx, esi
mov dword ptr [esi + 024h], 0Fh
mov dword ptr [esi + 028h], 0447A0000h
mov dword ptr [esi + 02Ch], 03F000000h
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641e76:
mov ecx, dword ptr [esi + 0Ch]
cmp ecx, ebx
je short loc_641ef9
cmp dword ptr [ecx + 0590h], 9
je short loc_641ef9
cmp dword ptr [ecx + 0594h], 2
je short loc_641ef9
cmp byte ptr [esi + 030h], bl
db 0Fh,085h,06h,0FCh,0FFh,0FFh ; jne 0x641a9e
mov edi, dword ptr [esp + 014h]
test dword ptr [edi + 0470h], 080000h
je short loc_641ebe
push edi
push 0330h
mov ecx, esi
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641ebe:
xor eax, eax
mov al, byte ptr [esi + 020h]
push eax
call near ptr _ZN8CVehicle20ClearGettingOutFlagsEh
mov eax, dword ptr [esi + 0Ch]
mov cl, byte ptr [esi + 021h]
mov byte ptr [esi + 020h], bl
mov dl, byte ptr [eax + 0485h]
sub dl, cl
push edi
mov byte ptr [eax + 0485h], dl
push 0CEh
mov ecx, esi
mov byte ptr [esi + 021h], bl
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641ef9:
mov edx, dword ptr [esp + 014h]
push edx
jmp short loc_641f6d
loc_641f00:
mov eax, dword ptr [esi + 0Ch]
cmp eax, ebx
mov dword ptr [esi + 024h], 024h
mov dword ptr [esi + 028h], 0447A0000h
mov dword ptr [esi + 02Ch], 03F000000h
je short loc_641f2f
cmp dword ptr [eax + 04F8h], 5
jne short loc_641f2f
mov dword ptr [eax + 04F8h], 1
loc_641f2f:
mov ecx, dword ptr [esp + 014h]
push ecx
push 0D4h
mov ecx, esi
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641f49:
cmp byte ptr [esi + 01Ah], bl
je short loc_641f68
mov edx, dword ptr [esp + 014h]
push edx
push 0D4h
mov ecx, esi
call near ptr sub_641530
mov edi, eax
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641f68:
mov eax, dword ptr [esp + 014h]
push eax
loc_641f6d:
mov ecx, esi
loc_641f6f:
push 0516h
call near ptr sub_641530
mov edi, eax
loc_641f7b:
mov eax, edi
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_641f84:
dd offset loc_641c55
dd offset loc_641c70
dd offset loc_641bad
dd offset loc_641be8
loc_641f94:
dd offset loc_641d56
dd offset loc_641d70
dd offset loc_641e42
dd offset loc_641e28
dd offset loc_641f49
dd offset loc_641f00
dd offset loc_641f7b
loc_641fb0:
db 00h,06h,06h,01h,02h,03h,04h,06h,06h,06h,06h,06h,06h,05h,090h,090h
.text ends
end
