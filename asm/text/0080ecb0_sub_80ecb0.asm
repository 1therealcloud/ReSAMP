.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public sub_80ecb0
public loc_80ece7
public loc_80ed07
public loc_80ed28
public loc_80ed49
public loc_80eda1
public loc_80edbe
public loc_80ee04
.text segment byte public use32 'CODE'
sub_80ecb0:
sub esp, 8
push esi
mov esi, dword ptr [esp + 010h]
test esi, esi
je near ptr loc_80ee04
lea eax, [esp + 010h]
mov dword ptr [esi], 0
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 5
call dword ptr [ecx + 024h]
mov eax, dword ptr [esp + 018h]
add esp, 8
test eax, eax
je short loc_80ece7
mov eax, dword ptr [esi]
or al, 1
mov dword ptr [esi], eax
loc_80ece7:
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 010h]
push edx
push 6
call dword ptr [eax + 024h]
mov eax, dword ptr [esp + 018h]
add esp, 8
test eax, eax
je short loc_80ed07
mov eax, dword ptr [esi]
or al, 2
mov dword ptr [esi], eax
loc_80ed07:
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esp + 010h]
push ecx
push 8
call dword ptr [edx + 024h]
mov eax, dword ptr [esp + 018h]
add esp, 8
test eax, eax
je short loc_80ed28
mov eax, dword ptr [esi]
or al, 4
mov dword ptr [esi], eax
loc_80ed28:
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esp + 010h]
push eax
push 0Ch
call dword ptr [ecx + 024h]
mov eax, dword ptr [esp + 018h]
add esp, 8
test eax, eax
je short loc_80ed49
mov eax, dword ptr [esi]
or al, 8
mov dword ptr [esi], eax
loc_80ed49:
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esi + 4]
push edi
push edx
push 7
call dword ptr [eax + 024h]
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esi + 8]
push ecx
push 0Ah
call dword ptr [edx + 024h]
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esi + 0Ch]
push eax
push 0Bh
call dword ptr [ecx + 024h]
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esi + 010h]
push edx
push 1
call dword ptr [eax + 024h]
mov ecx, dword ptr ds:[_RwEngineInstance]
lea edi, [esi + 014h]
push edi
push 2
call dword ptr [ecx + 024h]
add esp, 028h
test eax, eax
je short loc_80eda1
mov edx, dword ptr [edi]
mov dword ptr [esi + 018h], edx
jmp short loc_80edbe
loc_80eda1:
mov eax, dword ptr ds:[_RwEngineInstance]
push edi
push 3
call dword ptr [eax + 024h]
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esi + 018h]
push ecx
push 4
call dword ptr [edx + 024h]
add esp, 010h
loc_80edbe:
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esi + 01Ch]
push eax
push 9
call dword ptr [ecx + 024h]
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esi + 020h]
push edx
push 0Dh
call dword ptr [eax + 024h]
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esi + 024h]
push ecx
push 010h
call dword ptr [edx + 024h]
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esi + 028h]
push eax
push 0Fh
call dword ptr [ecx + 024h]
add esp, 020h
mov eax, esi
pop edi
pop esi
add esp, 8
ret
loc_80ee04:
push 080000016h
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
db 090h,090h
.text ends
end
