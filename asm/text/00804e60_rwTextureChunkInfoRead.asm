.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
public __rwTextureChunkInfoRead
public loc_804e7f
public loc_804ea1
.text segment byte public use32 'CODE'
__rwTextureChunkInfoRead:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
lea eax, [esp + 4]
push 0
push eax
push 1
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_804e7f
pop esi
pop ecx
ret
loc_804e7f:
lea ecx, [esp + 0Ch]
push 4
push ecx
push esi
mov dword ptr [esp + 018h], 0
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 4
je short loc_804ea1
xor eax, eax
pop esi
pop ecx
ret
loc_804ea1:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 014h]
lea edx, [eax + 0Ch]
add eax, -4
push eax
push esi
mov dword ptr [ecx], edx
call near ptr _Z12RwStreamSkipP8RwStreamj
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
mov edx, ecx
add esp, 8
and edx, 0FFh
mov dword ptr [eax], edx
mov edx, ecx
shr edx, 8
shr ecx, 0Ch
and edx, 0Fh
and ecx, 0Fh
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
