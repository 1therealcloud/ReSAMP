.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z24_rwStreamReadChunkHeaderP8RwStreamPjS1_S1_S1_:near
public __rwPluginRegistrySkipDataChunks
public loc_808c2c
public loc_808c31
public loc_808c39
public loc_808c7a
.text segment byte public use32 'CODE'
__rwPluginRegistrySkipDataChunks:
push ecx
push esi
mov esi, dword ptr [esp + 010h]
lea eax, [esp + 010h]
push 0
push eax
push 3
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_808c31
loc_808c2c:
xor eax, eax
pop esi
pop ecx
ret
loc_808c31:
mov eax, dword ptr [esp + 010h]
test eax, eax
jbe short loc_808c7a
loc_808c39:
push 0
lea ecx, [esp + 8]
push 0
push ecx
push 0
push esi
call near ptr _Z24_rwStreamReadChunkHeaderP8RwStreamPjS1_S1_S1_
add esp, 014h
test eax, eax
je short loc_808c2c
mov edx, dword ptr [esp + 4]
push edx
push esi
call near ptr _Z12RwStreamSkipP8RwStreamj
add esp, 8
test eax, eax
je short loc_808c2c
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 010h]
mov eax, 0FFFFFFF4h
sub eax, edx
add ecx, eax
mov dword ptr [esp + 010h], ecx
jne short loc_808c39
loc_808c7a:
mov eax, dword ptr [esp + 0Ch]
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
