.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern __rwStreamWriteVersionedChunkHeader:near
extern _nullString:byte
public __rwStringStreamWrite
public loc_80a4b0
public loc_80a4bb
public loc_80a4f1
.text segment byte public use32 'CODE'
__rwStringStreamWrite:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
test edi, edi
jne short loc_80a4b0
mov edi, offset _nullString
loc_80a4b0:
test edi, edi
mov eax, edi
jne short loc_80a4bb
mov eax, offset _nullString
loc_80a4bb:
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0120h]
mov ebx, dword ptr [esp + 018h]
mov esi, eax
add esi, 4
push 0FFFFh
and esi, 0FFFFFFFCh
push 036003h
push esi
push 2
push ebx
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 018h
test eax, eax
jne short loc_80a4f1
pop edi
pop esi
pop ebx
ret
loc_80a4f1:
push esi
push edi
push ebx
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
neg eax
sbb eax, eax
and eax, edi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
