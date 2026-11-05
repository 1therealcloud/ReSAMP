.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryStreamRead:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _ZN10CMemoryMgr6MallocEj:near
public _sub_72E080
public loc_72e0d0
public loc_72e0d6
public loc_72e0de
public loc_72e0e2
public loc_72e0f0
public loc_72e126
public loc_72e12d
.text segment byte public use32 'CODE'
_sub_72E080:
sub esp, 0Ch
lea eax, [esp + 4]
push eax
lea ecx, [esp + 0Ch]
push ecx
push 1
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_72e0d0
push 4
lea edx, [esp + 4]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 4
jne short loc_72e0d0
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
test eax, eax
mov dword ptr [edi + 4], eax
jle short loc_72e0d6
shl eax, 2
push 0
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
test eax, eax
mov dword ptr [edi], eax
jne short loc_72e0de
loc_72e0d0:
xor eax, eax
add esp, 0Ch
ret
loc_72e0d6:
mov dword ptr [edi], 0
jmp short loc_72e0e2
loc_72e0de:
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
loc_72e0e2:
push esi
xor esi, esi
test eax, eax
jle short loc_72e126
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_72e0f0:
lea ecx, [esp + 8]
push ecx
push 0
push 0Fh
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_72e12d
push ebx
call near ptr _RpGeometryStreamRead
mov edx, dword ptr [edi]
mov dword ptr [edx + esi*4], eax
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + esi*4]
add esp, 4
test ecx, ecx
je short loc_72e12d
mov eax, dword ptr [esp + 4]
inc esi
cmp esi, eax
jl short loc_72e0f0
loc_72e126:
mov eax, edi
pop esi
add esp, 0Ch
ret
loc_72e12d:
xor eax, eax
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
