.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z13RpClumpCreatev:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern __rwFrameListDeinitialize:near
extern __rwFrameListStreamRead:near
extern _sub_72E080:near
extern dummy_72E360:near
extern sub_72e270:near
public _Z20RpClumpGtaStreamReadP8RwStream
public loc_72e436
public loc_72e468
public loc_72e497
public loc_72e4b0
public loc_72e4f4
public loc_72e515
public loc_72e53e
public loc_72e55e
.text segment byte public use32 'CODE'
_Z20RpClumpGtaStreamReadP8RwStream:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 02Ch
push ebx
push esi
mov esi, dword ptr [ebp + 8]
push edi
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 01Ch]
push ecx
push 1
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_72e55e
push 0Ch
lea edx, [esp + 030h]
push edx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 0Ch
jne near ptr loc_72e55e
call near ptr _Z13RpClumpCreatev
mov edi, eax
test edi, edi
mov dword ptr [esp + 0Ch], edi
je near ptr loc_72e55e
lea eax, [esp + 010h]
push eax
push 0
push 0Eh
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_72e55e
lea ecx, [esp + 01Ch]
push ecx
push esi
call near ptr __rwFrameListStreamRead
add esp, 8
test eax, eax
jne short loc_72e436
push edi
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_72e436:
lea edx, [esp + 010h]
push edx
push 0
push 01Ah
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_72e468
lea eax, [esp + 01Ch]
push eax
call near ptr __rwFrameListDeinitialize
push edi
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_72e468:
lea edi, [esp + 024h]
mov ebx, esi
call near ptr _sub_72E080
test eax, eax
jne short loc_72e497
lea ecx, [esp + 01Ch]
push ecx
call near ptr __rwFrameListDeinitialize
mov edx, dword ptr [esp + 010h]
push edx
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_72e497:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [esp + 02Ch]
xor edi, edi
test eax, eax
jle short loc_72e4f4
mov edi, edi
loc_72e4b0:
lea eax, [esp + 014h]
push eax
push 0
push 014h
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_72e515
lea ecx, [esp + 024h]
push ecx
lea ebx, [esp + 020h]
mov eax, esi
call near ptr sub_72e270
add esp, 4
test eax, eax
je short loc_72e53e
mov edx, dword ptr [esp + 0Ch]
push eax
push edx
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
mov eax, dword ptr [esp + 034h]
add esp, 8
inc edi
cmp edi, eax
jl short loc_72e4b0
loc_72e4f4:
lea esi, [esp + 024h]
call near ptr dummy_72E360
lea ecx, [esp + 01Ch]
push ecx
call near ptr __rwFrameListDeinitialize
mov eax, dword ptr [esp + 010h]
add esp, 4
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_72e515:
lea esi, [esp + 024h]
call near ptr dummy_72E360
lea eax, [esp + 01Ch]
push eax
call near ptr __rwFrameListDeinitialize
mov ecx, dword ptr [esp + 010h]
push ecx
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_72e53e:
lea esi, [esp + 024h]
call near ptr dummy_72E360
lea edx, [esp + 01Ch]
push edx
call near ptr __rwFrameListDeinitialize
mov eax, dword ptr [esp + 010h]
push eax
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 8
loc_72e55e:
pop edi
pop esi
xor eax, eax
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
