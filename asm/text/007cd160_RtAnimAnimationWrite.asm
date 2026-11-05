.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern _RwStreamWriteReal:near
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern __rwStreamWriteVersionedChunkHeader:near
public _RtAnimAnimationWrite
public loc_7cd17a
public loc_7cd20c
.text segment byte public use32 'CODE'
_RtAnimAnimationWrite:
mov eax, dword ptr [esp + 8]
push esi
push eax
push 2
push 2
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov esi, eax
add esp, 0Ch
test esi, esi
jne short loc_7cd17a
pop esi
ret
loc_7cd17a:
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov dword ptr [esp + 014h], 0100h
mov ecx, dword ptr [edi]
call dword ptr [ecx + 028h]
add eax, 014h
push 0FFFFh
push 036003h
push eax
push 01Bh
push esi
call near ptr __rwStreamWriteVersionedChunkHeader
lea edx, [esp + 028h]
push 4
push edx
push esi
call near ptr _RwStreamWriteInt32
add esp, 024h
test eax, eax
je short loc_7cd20c
mov eax, dword ptr [edi]
push 4
push eax
push esi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je short loc_7cd20c
lea ecx, [edi + 4]
push 4
push ecx
push esi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je short loc_7cd20c
lea edx, [edi + 8]
push 4
push edx
push esi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je short loc_7cd20c
lea eax, [edi + 0Ch]
push 4
push eax
push esi
call near ptr _RwStreamWriteReal
add esp, 0Ch
test eax, eax
je short loc_7cd20c
mov ecx, dword ptr [edi]
push esi
push edi
call dword ptr [ecx + 024h]
add esp, 8
loc_7cd20c:
push 0
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
mov eax, 1
pop edi
pop esi
ret
db 090h
.text ends
end
