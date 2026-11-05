.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f8900:near
extern sub_5f90a0:near
extern sub_5f9530:near
extern sub_5f9710:near
extern sub_5f9840:near
extern sub_5f9b20:near
extern sub_5fb2d0:near
extern sub_5fb390:near
extern sub_5fb470:near
extern sub_5fb540:near
extern sub_5fbb90:near
extern sub_5fbcb0:near
extern sub_5fbd10:near
extern sub_5fbdf0:near
extern sub_5fbe70:near
extern sub_5fbf50:near
extern sub_5fc070:near
public sub_5fc200
public loc_5fc230
public loc_5fc245
public loc_5fc25a
public loc_5fc26f
public loc_5fc284
public loc_5fc299
public loc_5fc2ae
public loc_5fc2c3
public loc_5fc2d8
public loc_5fc2ed
public loc_5fc302
public loc_5fc317
public loc_5fc32c
public loc_5fc341
public loc_5fc356
public loc_5fc36b
public loc_5fc380
public loc_5fc391
public loc_5fc398
public loc_5fc3e0
.text segment byte public use32 'CODE'
sub_5fc200:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [eax + 0Ch]
push esi
mov esi, dword ptr [eax + 010h]
mov eax, dword ptr [esi]
push edi
mov ecx, esi
xor edi, edi
call dword ptr [eax + 4]
add eax, -7
cmp eax, 055h
db 0Fh,087h,06Fh,01h,00h,00h ; ja 0x5fc391
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x5fc3e0]
dd offset loc_5fc3e0
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x5fc398]
dd offset loc_5fc398
loc_5fc230:
mov edx, dword ptr [esp + 014h]
push ebx
push edx
push esi
call near ptr sub_5f8900
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc245:
mov eax, dword ptr [esp + 014h]
push ebx
push eax
push esi
call near ptr sub_5f90a0
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc25a:
mov ecx, dword ptr [esp + 014h]
push ebx
push ecx
push esi
call near ptr sub_5f9530
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc26f:
mov edx, dword ptr [esp + 014h]
push ebx
push edx
push esi
call near ptr sub_5f9710
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc284:
mov eax, dword ptr [esp + 014h]
push ebx
push eax
push esi
call near ptr sub_5fbb90
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc299:
mov ecx, dword ptr [esp + 014h]
push ebx
push ecx
push esi
call near ptr sub_5fb2d0
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc2ae:
mov edx, dword ptr [esp + 014h]
push ebx
push edx
push esi
call near ptr sub_5fbcb0
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc2c3:
mov eax, dword ptr [esp + 014h]
push ebx
push eax
push esi
call near ptr sub_5fbf50
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc2d8:
mov ecx, dword ptr [esp + 014h]
push ebx
push ecx
push esi
call near ptr sub_5fb390
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc2ed:
mov edx, dword ptr [esp + 014h]
push ebx
push edx
push esi
call near ptr sub_5fbd10
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc302:
mov eax, dword ptr [esp + 014h]
push ebx
push eax
push esi
call near ptr sub_5fbdf0
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc317:
mov ecx, dword ptr [esp + 014h]
push ebx
push ecx
push esi
call near ptr sub_5fbe70
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc32c:
mov edx, dword ptr [esp + 014h]
push ebx
push edx
push esi
call near ptr sub_5fc070
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc341:
mov eax, dword ptr [esp + 014h]
push ebx
push eax
push esi
call near ptr sub_5f9840
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc356:
mov ecx, dword ptr [esp + 014h]
push ebx
push ecx
push esi
call near ptr sub_5fb470
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc36b:
mov edx, dword ptr [esp + 014h]
push ebx
push edx
push esi
call near ptr sub_5fb540
add esp, 0Ch
mov edi, eax
pop edi
pop esi
pop ebx
ret
loc_5fc380:
mov eax, dword ptr [esp + 014h]
push ebx
push eax
push esi
call near ptr sub_5f9b20
add esp, 0Ch
mov edi, eax
loc_5fc391:
mov eax, edi
pop edi
pop esi
pop ebx
ret
nop
loc_5fc398:
dd offset loc_5fc317
dd offset loc_5fc2c3
dd offset loc_5fc302
dd offset loc_5fc2d8
dd offset loc_5fc2ed
dd offset loc_5fc284
dd offset loc_5fc299
dd offset loc_5fc32c
dd offset loc_5fc230
dd offset loc_5fc245
dd offset loc_5fc25a
dd offset loc_5fc356
dd offset loc_5fc2ae
dd offset loc_5fc36b
dd offset loc_5fc26f
dd offset loc_5fc341
dd offset loc_5fc380
dd offset loc_5fc391
loc_5fc3e0:
db 00h,011h,01h,011h,011h,011h,011h,011h,02h,011h,011h,011h,011h,03h,011h,011h
db 011h,011h,011h,011h,011h,011h,011h,011h,04h,011h,011h,011h,011h,05h,05h,06h
db 06h,011h,07h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,08h
db 09h,011h,0Ah,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h
db 0Bh,0Ch,07h,011h,0Dh,0Bh,0Eh,011h,011h,011h,011h,011h,011h,011h,011h,011h
db 011h,011h,011h,0Fh,011h,010h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
