.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public _Z12RwStreamReadP8RwStreamPvj
public loc_7ec9ee
public loc_7eca51
public loc_7eca6c
public loc_7eca76
public loc_7ecaa8
public loc_7ecad6
public loc_7ecaf2
public loc_7ecb1c
.text segment byte public use32 'CODE'
_Z12RwStreamReadP8RwStreamPvj:
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
push esi
mov eax, dword ptr [ebx]
push edi
dec eax
cmp eax, 3
db 0Fh,087h,0Bh,01h,00h,00h ; ja 0x7ecaf2
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7ecb1c]
dd offset loc_7ecb1c
loc_7ec9ee:
mov ebx, dword ptr [ebx + 0Ch]
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
mov ebp, 1
push esi
push ebp
push eax
call dword ptr [ecx + 0D0h]
mov edi, eax
add esp, 010h
cmp edi, esi
je short loc_7eca6c
mov edx, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [edx + 0E0h]
add esp, 4
mov dword ptr [esp + 010h], ebp
test eax, eax
je short loc_7eca51
push 5
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7eca51:
push 08000001Ah
call near ptr _Z8_rwerroriz
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7eca6c:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7eca76:
mov eax, dword ptr [ebx + 010h]
mov edx, dword ptr [ebx + 0Ch]
mov ebp, dword ptr [esp + 024h]
sub eax, edx
cmp ebp, eax
jbe short loc_7ecaa8
push 5
mov ebp, eax
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7ecaa8:
mov esi, dword ptr [ebx + 014h]
mov edi, dword ptr [ebx + 0Ch]
mov ecx, ebp
add esi, edi
mov edi, dword ptr [esp + 020h]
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
mov eax, ebp
pop ebp
pop ebx
add esp, 8
ret
loc_7ecad6:
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [ebx + 01Ch]
push ecx
push edx
push eax
call dword ptr [ebx + 010h]
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ecaf2:
push 0Eh
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ecb1c:
dd offset loc_7ec9ee
dd offset loc_7ec9ee
dd offset loc_7eca76
dd offset loc_7ecad6
nop
nop
nop
nop
.text ends
end
