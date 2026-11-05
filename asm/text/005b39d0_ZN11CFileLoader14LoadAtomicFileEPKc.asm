.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z17RpClumpStreamReadP8RwStream:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN11CFileLoader22FindRelatedModelInfoCBEP8RpAtomicPv:near
public _ZN11CFileLoader14LoadAtomicFileEPKc
public loc_5b3a19
public loc_5b3a1a
.text segment byte public use32 'CODE'
_ZN11CFileLoader14LoadAtomicFileEPKc:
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
je short loc_5b3a1a
push esi
push edi
call near ptr _Z17RpClumpStreamReadP8RwStream
mov esi, eax
add esp, 4
test esi, esi
je short loc_5b3a19
push esi
push offset _ZN11CFileLoader22FindRelatedModelInfoCBEP8RpAtomicPv
push esi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
push esi
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 010h
loc_5b3a19:
pop esi
loc_5b3a1a:
push 0
push edi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
