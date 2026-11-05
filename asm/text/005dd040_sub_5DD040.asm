.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _Z17RpClumpStreamReadP8RwStream:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
public _sub_5DD040
public loc_5dd073
.text segment byte public use32 'CODE'
_sub_5DD040:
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
je short loc_5dd073
push edi
push edi
push 010h
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_5dd073
push esi
call near ptr _Z17RpClumpStreamReadP8RwStream
add esp, 4
mov edi, eax
loc_5dd073:
push 0
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
