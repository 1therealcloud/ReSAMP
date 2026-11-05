.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z8_rwerroriz:near
public __rpWorldChunkInfoRead
public loc_763771
public loc_76379a
public loc_7637bd
.text segment byte public use32 'CODE'
__rpWorldChunkInfoRead:
sub esp, 040h
db 08Dh,044h,024h,00h ; lea eax, [esp]
lea ecx, [esp + 044h]
push ebx
mov ebx, dword ptr [esp + 048h]
push esi
push edi
push eax
push ecx
push 1
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_7637bd
mov edx, dword ptr [esp + 0Ch]
cmp edx, 034000h
jb near ptr loc_76379a
cmp edx, 036003h
ja near ptr loc_76379a
mov esi, dword ptr [esp + 054h]
mov ecx, 010h
xor eax, eax
mov edi, esi
cmp edx, 034001h
rep stosd
jae near ptr loc_763771
mov edx, dword ptr [esp + 050h]
mov ecx, 0Dh
lea edi, [esp + 018h]
push edx
rep stosd
lea eax, [esp + 01Ch]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 05Ch]
add esp, 0Ch
cmp eax, ecx
jne near ptr loc_7637bd
mov edx, dword ptr [esp + 018h]
lea eax, [esi + 4]
mov dword ptr [esi], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 020h]
add ecx, 0Ch
pop edi
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 030h]
mov dword ptr [esi + 014h], edx
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [esp + 038h]
mov dword ptr [esi + 01Ch], edx
mov edx, dword ptr [esp + 044h]
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [esp + 040h]
mov dword ptr [esi + 024h], edx
mov edx, dword ptr [esp + 054h]
mov dword ptr [esi + 020h], eax
mov eax, esi
pop esi
mov dword ptr [edx], ecx
pop ebx
add esp, 040h
ret
loc_763771:
mov eax, dword ptr [esp + 050h]
push eax
push esi
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 05Ch]
add esp, 0Ch
cmp eax, ecx
jne short loc_7637bd
mov edx, dword ptr [esp + 058h]
add ecx, 0Ch
mov eax, esi
pop edi
pop esi
mov dword ptr [edx], ecx
pop ebx
add esp, 040h
ret
loc_76379a:
push 080000004h
mov dword ptr [esp + 014h], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7637bd:
pop edi
pop esi
xor eax, eax
pop ebx
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
