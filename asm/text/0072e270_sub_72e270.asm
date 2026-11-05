.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicSetGeometry:near
extern _RpGeometryDestroy:near
extern _RpGeometryStreamRead:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z14RpAtomicCreatev:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
public sub_72e270
public loc_72e2af
public loc_72e2b7
public loc_72e2e4
public loc_72e30a
public loc_72e320
public loc_72e329
public loc_72e332
.text segment byte public use32 'CODE'
sub_72e270:
sub esp, 018h
push ebp
mov ebp, dword ptr [esp + 020h]
push edi
mov edi, eax
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 0Ch]
push ecx
push 1
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_72e2af
mov edx, dword ptr [esp + 8]
push edx
lea eax, [esp + 014h]
push eax
push edi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 014h]
add esp, 0Ch
cmp ecx, eax
je short loc_72e2b7
loc_72e2af:
pop edi
xor eax, eax
pop ebp
add esp, 018h
ret
loc_72e2b7:
push esi
call near ptr _Z14RpAtomicCreatev
mov esi, eax
test esi, esi
je short loc_72e329
mov cl, byte ptr [esp + 01Ch]
mov byte ptr [esi + 2], cl
mov eax, dword ptr [ebx + 4]
test eax, eax
je short loc_72e2e4
mov edx, dword ptr [ebx]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [edx + eax*4]
push ecx
push esi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
add esp, 8
loc_72e2e4:
mov eax, dword ptr [ebp + 4]
test eax, eax
je short loc_72e30a
mov edx, dword ptr [ebp]
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [edx + eax*4]
push 0
push ecx
push esi
call near ptr _RpAtomicSetGeometry
add esp, 0Ch
mov eax, esi
pop esi
pop edi
pop ebp
add esp, 018h
ret
loc_72e30a:
lea edx, [esp + 010h]
push edx
push 0
push 0Fh
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_72e332
loc_72e320:
push esi
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 4
loc_72e329:
pop esi
pop edi
xor eax, eax
pop ebp
add esp, 018h
ret
loc_72e332:
push edi
call near ptr _RpGeometryStreamRead
mov edi, eax
add esp, 4
test edi, edi
je short loc_72e320
push 0
push edi
push esi
call near ptr _RpAtomicSetGeometry
push edi
call near ptr _RpGeometryDestroy
add esp, 010h
mov eax, esi
pop esi
pop edi
pop ebp
add esp, 018h
ret
db 090h,090h,090h,090h
.text ends
end
