.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern aAb:byte
extern aRb_0:byte
extern aWb_0:byte
public _Z19_rwStreamInitializeP8RwStreami12RwStreamType18RwStreamAccessTypePKv
public loc_7ec827
public loc_7ec84d
public loc_7ec877
public loc_7ec8a4
public loc_7ec8d1
public loc_7ec8e5
public loc_7ec8f8
public loc_7ec90a
public loc_7ec91f
public loc_7ec92c
public loc_7ec94c
public loc_7ec960
public loc_7ec97d
public loc_7ec996
public loc_7ec998
public loc_7ec9b6
public loc_7ec9c0
.text segment byte public use32 'CODE'
_Z19_rwStreamInitializeP8RwStreami12RwStreamType18RwStreamAccessTypePKv:
sub esp, 010h
push ebx
mov ebx, dword ptr [esp + 018h]
push esi
xor esi, esi
cmp ebx, esi
jne short loc_7ec827
pop esi
xor eax, eax
pop ebx
add esp, 010h
ret
loc_7ec827:
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [ebx], ecx
dec ecx
push edi
cmp ecx, 3
mov dword ptr [ebx + 4], eax
mov dword ptr [ebx + 020h], edx
db 0Fh,087h,050h,01h,00h,00h ; ja 0x7ec996
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x7ec9c0]
dd offset loc_7ec9c0
loc_7ec84d:
mov edi, dword ptr [esp + 030h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [eax + 0ECh]
add esp, 4
cmp eax, -1
je near ptr loc_7ec9b6
mov esi, ebx
mov dword ptr [ebx + 0Ch], edi
mov eax, esi
pop edi
pop esi
pop ebx
add esp, 010h
ret
loc_7ec877:
mov edi, dword ptr [esp + 030h]
dec eax
je short loc_7ec8f8
dec eax
je short loc_7ec8e5
dec eax
je short loc_7ec8d1
push 0Dh
mov dword ptr [esp + 010h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 010h]
mov dword ptr [esp + 014h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7ec8a4:
push edi
push 080000002h
mov dword ptr [esp + 01Ch], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 01Ch]
mov dword ptr [esp + 020h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
mov eax, esi
pop edi
pop esi
pop ebx
add esp, 010h
ret
loc_7ec8d1:
mov edx, dword ptr ds:[_RwEngineInstance]
push offset aAb
push edi
call dword ptr [edx + 0C8h]
jmp short loc_7ec90a
loc_7ec8e5:
mov eax, dword ptr ds:[_RwEngineInstance]
push offset aWb_0
push edi
call dword ptr [eax + 0C8h]
jmp short loc_7ec90a
loc_7ec8f8:
mov ecx, dword ptr ds:[_RwEngineInstance]
push offset aRb_0
push edi
call dword ptr [ecx + 0C8h]
loc_7ec90a:
add esp, 8
cmp eax, esi
je short loc_7ec8a4
mov esi, ebx
mov dword ptr [ebx + 0Ch], eax
mov eax, esi
pop edi
pop esi
pop ebx
add esp, 010h
ret
loc_7ec91f:
dec eax
je short loc_7ec960
dec eax
je short loc_7ec94c
dec eax
je short loc_7ec92c
push 0Dh
jmp short loc_7ec998
loc_7ec92c:
mov eax, dword ptr [esp + 030h]
mov esi, ebx
pop edi
mov ecx, dword ptr [eax + 4]
mov dword ptr [ebx + 0Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [ebx + 010h], edx
mov eax, dword ptr [eax]
mov dword ptr [ebx + 014h], eax
mov eax, esi
pop esi
pop ebx
add esp, 010h
ret
loc_7ec94c:
mov dword ptr [ebx + 0Ch], esi
mov dword ptr [ebx + 010h], esi
mov dword ptr [ebx + 014h], esi
mov esi, ebx
mov eax, esi
pop edi
pop esi
pop ebx
add esp, 010h
ret
loc_7ec960:
mov eax, dword ptr [esp + 030h]
mov dword ptr [ebx + 0Ch], esi
mov esi, ebx
pop edi
mov ecx, dword ptr [eax + 4]
mov dword ptr [ebx + 010h], ecx
mov edx, dword ptr [eax]
mov eax, esi
mov dword ptr [ebx + 014h], edx
pop esi
pop ebx
add esp, 010h
ret
loc_7ec97d:
mov esi, dword ptr [esp + 030h]
lea edi, [ebx + 0Ch]
mov ecx, 5
rep movsd
mov esi, ebx
pop edi
mov eax, esi
pop esi
pop ebx
add esp, 010h
ret
loc_7ec996:
push 0Eh
loc_7ec998:
mov dword ptr [esp + 018h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 018h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7ec9b6:
mov eax, esi
pop edi
pop esi
pop ebx
add esp, 010h
ret
nop
loc_7ec9c0:
dd offset loc_7ec84d
dd offset loc_7ec877
dd offset loc_7ec91f
dd offset loc_7ec97d
.text ends
end
