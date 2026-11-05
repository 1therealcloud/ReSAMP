.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public _Z12RwStreamSkipP8RwStreamj
public loc_7ecd15
public loc_7ecd2c
public loc_7ecd7a
public loc_7ecd82
public loc_7ecd8a
public loc_7ecdc0
public loc_7ecdca
public loc_7ecde0
public loc_7ece08
.text segment byte public use32 'CODE'
_Z12RwStreamSkipP8RwStreamj:
mov eax, dword ptr [esp + 8]
sub esp, 8
test eax, eax
push esi
jne short loc_7ecd15
mov eax, dword ptr [esp + 010h]
pop esi
add esp, 8
ret
loc_7ecd15:
mov esi, dword ptr [esp + 010h]
mov ecx, dword ptr [esi]
dec ecx
cmp ecx, 3
db 0Fh,087h,0BBh,00h,00h,00h ; ja 0x7ecde0
db 0FFh,024h,08Dh,08h,0CEh,07Eh,00h ; jmp dword ptr [ecx*4 + 0x7ece08]
loc_7ecd2c:
push edi
mov edi, dword ptr [esi + 0Ch]
push 1
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [eax + 0E4h]
add esp, 0Ch
test eax, eax
je short loc_7ecd82
mov ecx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [ecx + 0E0h]
add esp, 4
test eax, eax
je short loc_7ecd7a
push 5
mov dword ptr [esp + 0Ch], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 0Ch]
mov dword ptr [esp + 010h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7ecd7a:
pop edi
xor eax, eax
pop esi
add esp, 8
ret
loc_7ecd82:
mov eax, esi
pop edi
pop esi
add esp, 8
ret
loc_7ecd8a:
mov ecx, dword ptr [esi + 0Ch]
add eax, ecx
mov ecx, dword ptr [esi + 010h]
cmp eax, ecx
jbe short loc_7ecdc0
push 5
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 8]
mov dword ptr [esp + 0Ch], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop esi
add esp, 8
ret
loc_7ecdc0:
mov dword ptr [esi + 0Ch], eax
mov eax, esi
pop esi
add esp, 8
ret
loc_7ecdca:
push eax
mov eax, dword ptr [esi + 01Ch]
push eax
call dword ptr [esi + 018h]
add esp, 8
neg eax
sbb eax, eax
and eax, esi
pop esi
add esp, 8
ret
loc_7ecde0:
push 0Eh
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 8]
mov dword ptr [esp + 0Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop esi
add esp, 8
ret
db 090h
loc_7ece08:
dd offset loc_7ecd2c
db 02Ch,0CDh,07Eh,00h,08Ah,0CDh,07Eh,00h,0CAh,0CDh,07Eh,00h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
