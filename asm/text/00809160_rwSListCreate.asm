.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public __rwSListCreate
public loc_8091ab
public loc_809226
.text segment byte public use32 'CODE'
__rwSListCreate:
mov eax, dword ptr ds:[_RwEngineInstance]
sub esp, 8
push esi
push 030000h
push 010h
call dword ptr [eax + 0134h]
mov esi, eax
add esp, 8
test esi, esi
jne short loc_8091ab
push 010h
push 080000013h
mov dword ptr [esp + 0Ch], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 010h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop esi
add esp, 8
ret
loc_8091ab:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 0Ch], eax
or edx, 01000000h
lea eax, [eax + eax*4]
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 014h
mov ecx, dword ptr ds:[_RwEngineInstance]
shl eax, 2
push edx
push eax
call dword ptr [ecx + 0134h]
add esp, 8
mov dword ptr [esi], eax
test eax, eax
jne short loc_809226
mov edx, dword ptr [esi + 8]
mov dword ptr [esp + 4], 1
imul edx, dword ptr [esi + 0Ch]
push edx
push 080000013h
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 010h], eax
lea eax, [esp + 0Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [ecx + 0138h]
add esp, 010h
xor eax, eax
pop esi
add esp, 8
ret
loc_809226:
mov eax, esi
pop esi
add esp, 8
ret
db 090h,090h,090h
.text ends
end
