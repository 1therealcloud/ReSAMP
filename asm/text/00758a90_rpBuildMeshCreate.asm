.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c926f0:byte
public __rpBuildMeshCreate
public loc_758b2b
public loc_758b36
public loc_758b4c
.text segment byte public use32 'CODE'
__rpBuildMeshCreate:
mov eax, dword ptr ds:[unk_c926f0]
mov ecx, dword ptr ds:[_RwEngineInstance]
sub esp, 8
push ebx
push esi
push edi
push 030502h
push eax
call dword ptr [ecx + 0144h]
mov edi, eax
add esp, 8
test edi, edi
je near ptr loc_758b4c
mov ebx, dword ptr [esp + 018h]
mov dword ptr [edi + 4], 0
test ebx, ebx
je short loc_758b36
mov edx, dword ptr ds:[_RwEngineInstance]
lea esi, [ebx + ebx*4]
shl esi, 2
push 01030502h
push esi
call dword ptr [edx + 0134h]
add esp, 8
mov dword ptr [edi + 8], eax
test eax, eax
jne short loc_758b2b
mov eax, dword ptr ds:[unk_c926f0]
mov ecx, dword ptr ds:[_RwEngineInstance]
push edi
push eax
call dword ptr [ecx + 0148h]
push esi
push 080000013h
mov dword ptr [esp + 01Ch], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 01Ch]
mov dword ptr [esp + 020h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 014h
xor eax, eax
pop edi
pop esi
pop ebx
add esp, 8
ret
loc_758b2b:
mov dword ptr [edi], ebx
mov eax, edi
pop edi
pop esi
pop ebx
add esp, 8
ret
loc_758b36:
mov dword ptr [edi + 8], 0
mov dword ptr [edi], 0
mov eax, edi
pop edi
pop esi
pop ebx
add esp, 8
ret
loc_758b4c:
push 0Ch
push 080000013h
mov dword ptr [esp + 014h], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
