.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i:near
extern _Z8_rwerroriz:near
extern __rwDeviceGetHandle:near
extern _engineTKList:byte
extern unk_c979c8:byte
extern unk_c97b00:byte
extern unk_c97b20:byte
public _Z12RwEngineOpenP18RwEngineOpenParams
public loc_7f2f86
public loc_7f307b
public loc_7f30a3
public loc_7f30dd
public loc_7f3106
public loc_7f3127
.text segment byte public use32 'CODE'
_Z12RwEngineOpenP18RwEngineOpenParams:
mov eax, dword ptr ds:[_RwEngineInstance]
sub esp, 8
test eax, eax
jne short loc_7f2f86
mov eax, offset unk_c979c8
mov dword ptr ds:[_RwEngineInstance], eax
loc_7f2f86:
mov edx, dword ptr [eax + 0150h]
push ebx
push ebp
push esi
push edi
mov edi, 1
xor ecx, ecx
cmp edx, edi
sete cl
mov esi, ecx
test esi, esi
je near ptr loc_7f3106
mov ecx, dword ptr [esp + 01Ch]
xor edx, edx
test ecx, ecx
setne dl
mov esi, edx
test esi, esi
je near ptr loc_7f30dd
call near ptr __rwDeviceGetHandle
mov ebx, eax
xor eax, eax
test ebx, ebx
setne al
test eax, eax
je near ptr loc_7f3127
mov eax, dword ptr ds:[_engineTKList]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 040000h
push eax
call dword ptr [ecx + 0134h]
add esp, 8
mov dword ptr ds:[_RwEngineInstance], eax
test eax, eax
je near ptr loc_7f30a3
mov ecx, 056h
mov esi, offset unk_c979c8
mov edi, eax
mov ebp, eax
rep movsd
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
lea edx, [eax + 0134h]
add eax, 010h
push edx
push eax
push 4
push ebx
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
mov eax, dword ptr [esp + 030h]
push 0
push eax
push 0
push 0
push ebx
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
add esp, 028h
test eax, eax
je short loc_7f307b
mov ecx, dword ptr ds:[_RwEngineInstance]
push 01Dh
add ecx, 048h
push 0
push ecx
push 0Bh
push ebx
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
mov eax, dword ptr ds:[unk_c97b20]
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 014h
inc eax
mov dword ptr ds:[unk_c97b20], eax
mov eax, 1
pop edi
pop esi
pop ebp
mov dword ptr [ecx + 0150h], 2
pop ebx
add esp, 8
ret
loc_7f307b:
mov edi, offset unk_c979c8
mov ecx, 056h
mov esi, ebp
mov dword ptr ds:[_RwEngineInstance], edi
rep movsd
push ebp
call dword ptr ds:[unk_c97b00]
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7f30a3:
mov edx, dword ptr ds:[_engineTKList]
mov dword ptr ds:[_RwEngineInstance], offset unk_c979c8
push edx
push 080000013h
mov dword ptr [esp + 018h], edi
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 018h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7f30dd:
push 080000016h
mov dword ptr [esp + 014h], edi
call near ptr _Z8_rwerroriz
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7f3106:
push 080000001h
mov dword ptr [esp + 014h], edi
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
mov eax, esi
loc_7f3127:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h
.text ends
end
