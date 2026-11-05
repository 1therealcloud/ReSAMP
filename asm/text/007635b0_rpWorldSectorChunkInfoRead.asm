.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
public __rpWorldSectorChunkInfoRead
public loc_7635cf
public loc_7635f6
.text segment byte public use32 'CODE'
__rpWorldSectorChunkInfoRead:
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
jne short loc_7635cf
pop esi
pop ebx
ret
loc_7635cf:
mov esi, dword ptr [esp + 010h]
push edi
mov ecx, 0Bh
xor eax, eax
mov edi, esi
push 02Ch
push esi
push ebx
rep stosd
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 02Ch
pop edi
je short loc_7635f6
pop esi
xor eax, eax
pop ebx
ret
loc_7635f6:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 014h]
lea ecx, [eax + 0Ch]
add eax, -02Ch
push eax
push ebx
mov dword ptr [edx], ecx
call near ptr _Z12RwStreamSkipP8RwStreamj
add esp, 8
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
