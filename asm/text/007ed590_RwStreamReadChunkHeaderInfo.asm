.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ChunkIsComplex:near
extern _Z24_rwStreamReadChunkHeaderP8RwStreamPjS1_S1_S1_:near
public _RwStreamReadChunkHeaderInfo
public loc_7ed5be
.text segment byte public use32 'CODE'
_RwStreamReadChunkHeaderInfo:
sub esp, 0Ch
lea eax, [esp + 8]
lea ecx, [esp + 4]
db 08Dh,054h,024h,00h ; lea edx, [esp]
push esi
mov esi, dword ptr [esp + 014h]
push eax
push ecx
lea eax, [esp + 01Ch]
push edx
push eax
push esi
call near ptr _Z24_rwStreamReadChunkHeaderP8RwStreamPjS1_S1_S1_
add esp, 014h
test eax, eax
jne short loc_7ed5be
pop esi
add esp, 0Ch
ret
loc_7ed5be:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 4]
push ecx
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
call near ptr _ChunkIsComplex
add esp, 4
mov dword ptr [ecx + 010h], eax
mov eax, esi
pop esi
add esp, 0Ch
ret
.text ends
end
