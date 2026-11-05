.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFrameAddChildNoUpdate:near
extern _RwFrameDestroyHierarchy:near
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z13RwFrameCreatev:near
extern _Z15RwFrameAddChildP7RwFrameS0_:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z8_rwerroriz:near
extern __rwFrameListDirtyListUpdate:byte
extern __rwMatrixDeterminant:near
extern __rwMatrixNormalError:near
extern __rwMatrixOrthogonalError:near
extern __rwPluginRegistryReadDataChunks:near
extern _frameTKList:byte
extern unk_858c58:byte
extern unk_862cd0:byte
public __rwFrameListStreamRead
public loc_807a2d
public loc_807a3b
public loc_807b0f
public loc_807b17
public loc_807b3f
public loc_807b44
public loc_807b47
public loc_807b58
public loc_807b5e
public loc_807b7f
public loc_807b89
public loc_807ba5
public loc_807bc0
public loc_807be6
public loc_807c05
.text segment byte public use32 'CODE'
__rwFrameListStreamRead:
sub esp, 04Ch
lea eax, [esp + 4]
lea ecx, [esp + 8]
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 060h]
push eax
mov esi, 1
push ecx
push esi
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_807c05
mov eax, dword ptr [esp + 014h]
cmp eax, 034000h
jb near ptr loc_807be6
cmp eax, 036003h
ja near ptr loc_807be6
lea edx, [esp + 010h]
push 4
push edx
push edi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 4
jne near ptr loc_807c05
mov ebx, dword ptr [esp + 064h]
mov eax, dword ptr [esp + 010h]
push 03000Eh
mov dword ptr [ebx + 4], eax
mov ecx, dword ptr ds:[_RwEngineInstance]
shl eax, 2
push eax
call dword ptr [ecx + 0134h]
add esp, 8
mov dword ptr [ebx], eax
test eax, eax
jne short loc_807a2d
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 01Ch], esi
lea eax, [edx*4]
push eax
push 080000013h
call near ptr _Z8_rwerroriz
lea ecx, [esp + 024h]
mov dword ptr [esp + 028h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 04Ch
ret
loc_807a2d:
mov eax, dword ptr [esp + 010h]
xor ebp, ebp
test eax, eax
jle near ptr loc_807b58
loc_807a3b:
lea edx, [esp + 024h]
push 038h
push edx
push edi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 038h
jne near ptr loc_807b89
call near ptr _Z13RwFrameCreatev
mov edi, eax
test edi, edi
je near ptr loc_807ba5
mov ecx, dword ptr [esp + 024h]
lea esi, [edi + 010h]
mov eax, esi
push esi
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 030h]
lea edx, [esi + 010h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 034h]
mov dword ptr [edx], eax
mov ecx, dword ptr [esp + 038h]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [esp + 03Ch]
lea ecx, [esi + 020h]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 044h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 048h]
lea eax, [esi + 030h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 050h]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 054h]
mov dword ptr [eax + 8], ecx
call near ptr __rwMatrixNormalError
fcomp dword ptr ds:[unk_858c58]
add esp, 4
fnstsw ax
test ah, 041h
jp short loc_807b0f
push esi
call near ptr __rwMatrixOrthogonalError
fcomp dword ptr ds:[unk_858c58]
add esp, 4
fnstsw ax
test ah, 041h
jp short loc_807b0f
push esi
call near ptr __rwMatrixDeterminant
fcomp dword ptr ds:[unk_862cd0]
add esp, 4
fnstsw ax
and eax, 0100h
jne short loc_807b0f
mov eax, dword ptr [esi + 0Ch]
and eax, 0FFFDFFFFh
jmp short loc_807b17
loc_807b0f:
mov eax, dword ptr [esi + 0Ch]
and eax, 0FFFDFFFCh
loc_807b17:
mov dword ptr [esi + 0Ch], eax
mov edx, dword ptr [ebx]
mov dword ptr [edx + ebp*4], edi
mov eax, dword ptr [esp + 054h]
test eax, eax
jl short loc_807b47
mov ecx, dword ptr ds:[__rwFrameListDirtyListUpdate]
push edi
test ecx, ecx
mov ecx, dword ptr [ebx]
mov edx, dword ptr [ecx + eax*4]
push edx
je short loc_807b3f
call near ptr _Z15RwFrameAddChildP7RwFrameS0_
jmp short loc_807b44
loc_807b3f:
call near ptr _RwFrameAddChildNoUpdate
loc_807b44:
add esp, 8
loc_807b47:
mov eax, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 060h]
inc ebp
cmp ebp, eax
jl near ptr loc_807a3b
loc_807b58:
xor esi, esi
test eax, eax
jle short loc_807b7f
loc_807b5e:
mov ecx, dword ptr [ebx]
mov eax, dword ptr [ecx + esi*4]
push eax
push edi
push offset _frameTKList
call near ptr __rwPluginRegistryReadDataChunks
add esp, 0Ch
test eax, eax
je short loc_807bc0
mov eax, dword ptr [esp + 010h]
inc esi
cmp esi, eax
jl short loc_807b5e
loc_807b7f:
pop edi
pop esi
mov eax, ebx
pop ebp
pop ebx
add esp, 04Ch
ret
loc_807b89:
mov eax, dword ptr [ebx]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 04Ch
ret
loc_807ba5:
mov edx, dword ptr [ebx]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 04Ch
ret
loc_807bc0:
mov edx, dword ptr [ebx]
mov eax, dword ptr [edx]
push eax
call near ptr _RwFrameDestroyHierarchy
mov ecx, dword ptr [ebx]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 04Ch
ret
loc_807be6:
push 080000004h
mov dword ptr [esp + 020h], esi
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 024h], eax
lea eax, [esp + 020h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_807c05:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 04Ch
ret
db 090h
.text ends
end
