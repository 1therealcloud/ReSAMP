.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
public __rpMaterialChunkInfoRead
public loc_74dcdf
public loc_74dd0c
public loc_74dd28
.text segment byte public use32 'CODE'
__rpMaterialChunkInfoRead:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
lea eax, [esp + 0Ch]
push 0
push eax
push 1
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_74dcdf
pop esi
pop ebx
ret
loc_74dcdf:
mov esi, dword ptr [esp + 010h]
push edi
mov ecx, 7
xor eax, eax
mov edi, esi
rep stosd
mov ecx, dword ptr [esp + 010h]
push ecx
push esi
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 01Ch]
add esp, 0Ch
cmp eax, ecx
pop edi
je short loc_74dd0c
pop esi
xor eax, eax
pop ebx
ret
loc_74dd0c:
mov eax, dword ptr [esp + 014h]
lea edx, [ecx + 0Ch]
cmp ecx, 010h
mov dword ptr [eax], edx
ja short loc_74dd28
mov eax, 03F800000h
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 014h], eax
loc_74dd28:
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
