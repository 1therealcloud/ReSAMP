.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
public __rpGeometryChunkInfoRead
public loc_74d774
public loc_74d79e
.text segment byte public use32 'CODE'
__rpGeometryChunkInfoRead:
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
jne short loc_74d774
pop edi
pop esi
pop ecx
ret
loc_74d774:
mov esi, dword ptr [esp + 014h]
xor edx, edx
mov eax, esi
push 010h
push esi
push edi
mov dword ptr [eax], edx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 0Ch], edx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 010h
je short loc_74d79e
pop edi
xor eax, eax
pop esi
pop ecx
ret
loc_74d79e:
mov ecx, dword ptr [esp + 010h]
add ecx, -010h
push ecx
push edi
call near ptr _Z12RwStreamSkipP8RwStreamj
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 020h]
add esp, 8
add edx, 0Ch
mov dword ptr [eax], edx
mov eax, esi
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
