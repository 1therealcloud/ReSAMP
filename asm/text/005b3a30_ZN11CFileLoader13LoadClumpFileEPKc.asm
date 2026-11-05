.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z16GetFrameNodeNameP7RwFrame:near
extern _Z17RpClumpStreamReadP8RwStream:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
public _ZN11CFileLoader13LoadClumpFileEPKc
public loc_5b3a55
public loc_5b3a89
public loc_5b3a91
public loc_5b3aa5
.text segment byte public use32 'CODE'
_ZN11CFileLoader13LoadClumpFileEPKc:
mov eax, dword ptr [esp + 4]
push edi
push eax
push 1
push 2
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
push 0
push 0
mov edi, eax
push 010h
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 01Ch
test eax, eax
je short loc_5b3aa5
push esi
loc_5b3a55:
push edi
call near ptr _Z17RpClumpStreamReadP8RwStream
mov esi, eax
add esp, 4
test esi, esi
je short loc_5b3a91
mov eax, dword ptr [esi + 4]
push 0
push eax
call near ptr _Z16GetFrameNodeNameP7RwFrame
add esp, 4
push eax
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
test eax, eax
push esi
je short loc_5b3a89
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 040h]
jmp short loc_5b3a91
loc_5b3a89:
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 4
loc_5b3a91:
push 0
push 0
push 010h
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_5b3a55
pop esi
loc_5b3aa5:
push 0
push edi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
