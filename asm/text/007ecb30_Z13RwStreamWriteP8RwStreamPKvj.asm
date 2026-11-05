.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public _Z13RwStreamWriteP8RwStreamPKvj
public loc_7ecb4d
public loc_7ecb8c
public loc_7ecb95
public loc_7ecbec
public loc_7ecbf3
public loc_7ecc16
public loc_7ecc65
public loc_7ecc6b
public loc_7ecc9a
public loc_7eccbb
public loc_7ecccf
public loc_7ecce4
.text segment byte public use32 'CODE'
_Z13RwStreamWriteP8RwStreamPKvj:
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
push esi
mov eax, dword ptr [ebx]
dec eax
cmp eax, 3
db 0Fh,087h,075h,01h,00h,00h ; ja 0x7eccbb
db 0FFh,024h,085h,0E4h,0CCh,07Eh,00h ; jmp dword ptr [eax*4 + 0x7ecce4]
loc_7ecb4d:
mov eax, dword ptr [ebx + 0Ch]
mov esi, dword ptr [esp + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
mov eax, dword ptr [esp + 020h]
push esi
push 1
push eax
call dword ptr [ecx + 0D4h]
add esp, 010h
cmp eax, esi
je short loc_7ecb8c
push 08000001Ch
mov dword ptr [esp + 010h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 010h]
push edx
jmp near ptr loc_7ecccf
loc_7ecb8c:
pop esi
mov eax, ebx
pop ebp
pop ebx
add esp, 8
ret
loc_7ecb95:
mov eax, dword ptr [ebx + 014h]
test eax, eax
jne short loc_7ecbf3
mov eax, dword ptr ds:[_RwEngineInstance]
push 030404h
push 0200h
call dword ptr [eax + 0134h]
add esp, 8
mov dword ptr [ebx + 014h], eax
test eax, eax
jne short loc_7ecbec
push 0200h
push 080000013h
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ecbec:
mov dword ptr [ebx + 010h], 0200h
loc_7ecbf3:
mov eax, dword ptr [ebx + 010h]
mov esi, dword ptr [ebx + 0Ch]
mov ebp, dword ptr [esp + 020h]
mov edx, eax
sub edx, esi
cmp edx, ebp
jae short loc_7ecc6b
cmp ebp, 0200h
lea esi, [eax + 0200h]
jb short loc_7ecc16
lea esi, [eax + ebp*1]
loc_7ecc16:
mov eax, dword ptr [ebx + 014h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 01030404h
push esi
push eax
call dword ptr [ecx + 013Ch]
add esp, 0Ch
test eax, eax
jne short loc_7ecc65
mov ebp, dword ptr [ebx + 010h]
mov dword ptr [esp + 0Ch], 1
sub esi, ebp
push esi
push 080000013h
call near ptr _Z8_rwerroriz
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ecc65:
mov dword ptr [ebx + 014h], eax
mov dword ptr [ebx + 010h], esi
loc_7ecc6b:
mov eax, dword ptr [ebx + 0Ch]
mov esi, dword ptr [esp + 01Ch]
push edi
mov edi, dword ptr [ebx + 014h]
mov ecx, ebp
add edi, eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebx + 0Ch]
pop edi
add eax, ebp
pop esi
mov dword ptr [ebx + 0Ch], eax
mov eax, ebx
pop ebp
pop ebx
add esp, 8
ret
loc_7ecc9a:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [ebx + 01Ch]
push ecx
push edx
push eax
call dword ptr [ebx + 014h]
add esp, 0Ch
neg eax
sbb eax, eax
pop esi
and eax, ebx
pop ebp
pop ebx
add esp, 8
ret
loc_7eccbb:
push 0Eh
mov dword ptr [esp + 010h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 010h]
push ecx
loc_7ecccf:
mov dword ptr [esp + 018h], eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ecce4:
dd offset loc_7ecb4d
db 04Dh,0CBh,07Eh,00h,095h,0CBh,07Eh,00h,09Ah,0CCh,07Eh,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
