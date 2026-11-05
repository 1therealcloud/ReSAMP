.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern __rwSListCreate:near
extern __rwSListDestroy:near
extern __rwSListGetNewEntry:near
public _RtDictSchemaCreateDict
public loc_7cede6
public loc_7cee26
public loc_7cee32
.text segment byte public use32 'CODE'
_RtDictSchemaCreateDict:
sub esp, 8
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov eax, dword ptr [esi + 4]
or eax, 030000h
push eax
push 8
call dword ptr [ecx + 0134h]
mov edi, eax
add esp, 8
test edi, edi
jne short loc_7cede6
push 8
push 080000013h
mov dword ptr [esp + 010h], 01BFh
call near ptr _Z8_rwerroriz
lea edx, [esp + 010h]
mov dword ptr [esp + 014h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
add esp, 8
ret
loc_7cede6:
mov eax, dword ptr [esi + 4]
or eax, 030000h
push eax
push 4
call near ptr __rwSListCreate
add esp, 8
mov dword ptr [edi + 4], eax
test eax, eax
je short loc_7cee32
mov dword ptr [edi], esi
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi + 010h]
or ecx, 030000h
push ecx
push edx
call near ptr __rwSListGetNewEntry
add esp, 8
test eax, eax
je short loc_7cee26
mov dword ptr [eax], edi
mov eax, edi
pop edi
pop esi
add esp, 8
ret
loc_7cee26:
mov eax, dword ptr [edi + 4]
push eax
call near ptr __rwSListDestroy
add esp, 4
loc_7cee32:
mov ecx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [ecx + 0138h]
add esp, 4
xor eax, eax
pop edi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
