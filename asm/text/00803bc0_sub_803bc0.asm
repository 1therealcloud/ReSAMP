.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z21RwImageAllocatePixelsP7RwImage:near
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern unk_8e2670:byte
extern unk_c9a65c:byte
public sub_803bc0
public loc_803be6
public loc_803c2f
public loc_803c52
public loc_803c7c
public loc_803c8c
public loc_803c90
public loc_803ca6
public loc_803cc3
public loc_803cd6
public loc_803cf6
.text segment byte public use32 'CODE'
sub_803bc0:
sub esp, 018h
db 08Dh,044h,024h,00h ; lea eax, [esp]
lea ecx, [esp + 4]
push ebx
mov ebx, dword ptr [esp + 020h]
push eax
push ecx
push 1
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_803be6
pop ebx
add esp, 018h
ret
loc_803be6:
push ebp
push esi
push edi
lea edx, [esp + 018h]
push 010h
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr ds:[unk_c9a65c]
mov edi, dword ptr [esp + 02Ch]
mov ebp, dword ptr [esp + 028h]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 030018h
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
xor eax, eax
add esp, 014h
cmp esi, eax
jne short loc_803c2f
xor esi, esi
jmp short loc_803c52
loc_803c2f:
mov ecx, dword ptr [esp + 02Ch]
push esi
push offset unk_8e2670
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], ebp
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi], eax
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
add esp, 8
loc_803c52:
push esi
call near ptr _Z21RwImageAllocatePixelsP7RwImage
mov edi, dword ptr [esi + 010h]
mov eax, dword ptr [esp + 028h]
add esp, 4
cmp edi, eax
jne short loc_803c7c
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [esi + 014h]
imul edx, edi
push edx
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
jmp short loc_803cd6
loc_803c7c:
mov ecx, dword ptr [esp + 01Ch]
xor ebp, ebp
cmp ecx, ebp
mov dword ptr [esp + 02Ch], ebp
jle short loc_803cd6
jmp short loc_803c90
loc_803c8c:
mov eax, dword ptr [esp + 024h]
loc_803c90:
cmp edi, eax
jle short loc_803ca6
mov ecx, dword ptr [esi + 014h]
push eax
add ecx, ebp
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
jmp short loc_803cc3
loc_803ca6:
mov edx, dword ptr [esi + 014h]
push edi
add edx, ebp
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [esp + 030h]
sub eax, edi
push eax
push ebx
call near ptr _Z12RwStreamSkipP8RwStreamj
add esp, 014h
loc_803cc3:
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 01Ch]
inc eax
add ebp, edi
cmp eax, ecx
mov dword ptr [esp + 02Ch], eax
jl short loc_803c8c
loc_803cd6:
mov ecx, dword ptr [esi + 0Ch]
cmp ecx, 8
jg short loc_803cf6
mov edx, 1
mov eax, dword ptr [esi + 018h]
shl edx, cl
shl edx, 2
push edx
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
loc_803cf6:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
.text ends
end
