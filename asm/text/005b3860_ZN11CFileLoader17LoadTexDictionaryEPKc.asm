.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z21RwTexDictionaryCreatev:near
extern _Z28RwTexDictionaryGtaStreamReadP8RwStream:near
public _ZN11CFileLoader17LoadTexDictionaryEPKc
public loc_5b3897
public loc_5b38a6
public loc_5b38ad
.text segment byte public use32 'CODE'
_ZN11CFileLoader17LoadTexDictionaryEPKc:
mov eax, dword ptr [esp + 4]
push esi
push edi
push eax
push 1
push 2
xor edi, edi
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov esi, eax
add esp, 0Ch
test esi, esi
je short loc_5b38a6
push edi
push edi
push 016h
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_5b3897
push esi
call near ptr _Z28RwTexDictionaryGtaStreamReadP8RwStream
add esp, 4
mov edi, eax
loc_5b3897:
push 0
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
test edi, edi
jne short loc_5b38ad
loc_5b38a6:
pop edi
pop esi
jmp near ptr _Z21RwTexDictionaryCreatev
loc_5b38ad:
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
