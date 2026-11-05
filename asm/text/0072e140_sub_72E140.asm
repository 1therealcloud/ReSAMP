.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryStreamRead:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _ZN10CMemoryMgr6MallocEj:near
extern unk_8d607c:byte
public _sub_72E140
public loc_72e17f
public loc_72e187
public loc_72e1c7
public loc_72e1c9
public loc_72e1d0
public loc_72e207
public loc_72e209
public loc_72e210
.text segment byte public use32 'CODE'
_sub_72E140:
sub esp, 0Ch
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 014h]
push ecx
push 1
xor esi, esi
push ebp
mov dword ptr ds:[unk_8d607c], esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_72e17f
push 4
lea edx, [esp + 0Ch]
push edx
push ebp
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 4
je short loc_72e187
loc_72e17f:
pop esi
xor eax, eax
pop ebp
add esp, 0Ch
ret
loc_72e187:
mov ecx, dword ptr [esp + 8]
mov eax, ecx
cdq
sub eax, edx
sar eax, 1
cmp ecx, esi
push edi
mov dword ptr ds:[unk_8d607c], eax
mov dword ptr [ebx + 4], ecx
jle short loc_72e1c7
lea eax, [ecx*4]
push esi
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov edi, eax
add esp, 8
xor eax, eax
cmp edi, esi
mov dword ptr [ebx], edi
je short loc_72e209
mov ecx, dword ptr [esp + 0Ch]
rep stosd
mov eax, dword ptr ds:[unk_8d607c]
jmp short loc_72e1c9
loc_72e1c7:
mov dword ptr [ebx], esi
loc_72e1c9:
test eax, eax
jle short loc_72e207
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_72e1d0:
lea ecx, [esp + 010h]
push ecx
push 0
push 0Fh
push ebp
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_72e210
push ebp
call near ptr _RpGeometryStreamRead
mov edx, dword ptr [ebx]
mov dword ptr [edx + esi*4], eax
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax + esi*4]
add esp, 4
test ecx, ecx
je short loc_72e210
mov eax, dword ptr ds:[unk_8d607c]
inc esi
cmp esi, eax
jl short loc_72e1d0
loc_72e207:
mov eax, ebx
loc_72e209:
pop edi
pop esi
pop ebp
add esp, 0Ch
ret
loc_72e210:
pop edi
pop esi
xor eax, eax
pop ebp
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
