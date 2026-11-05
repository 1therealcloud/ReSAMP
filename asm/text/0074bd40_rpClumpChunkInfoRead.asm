.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
public __rpClumpChunkInfoRead
public loc_74bd64
public loc_74bd7f
.text segment byte public use32 'CODE'
__rpClumpChunkInfoRead:
push ecx
push esi
lea eax, [esp + 4]
push edi
mov edi, dword ptr [esp + 010h]
lea ecx, [esp + 010h]
push eax
push ecx
push 1
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_74bd64
pop edi
pop esi
pop ecx
ret
loc_74bd64:
mov esi, dword ptr [esp + 014h]
push 0Ch
push esi
push edi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 0Ch
je short loc_74bd7f
pop edi
xor eax, eax
pop esi
pop ecx
ret
loc_74bd7f:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 018h]
add edx, 0Ch
pop edi
mov dword ptr [eax], edx
mov eax, esi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
