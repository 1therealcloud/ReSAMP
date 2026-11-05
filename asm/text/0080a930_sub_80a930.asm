.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern __rwStreamWriteVersionedChunkHeader:near
extern __rwStringStreamGetSize:near
extern __rwStringStreamWrite:near
public sub_80a930
public loc_80a962
public loc_80a983
.text segment byte public use32 'CODE'
sub_80a930:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
call near ptr __rwStringStreamGetSize
mov esi, dword ptr [esp + 014h]
add eax, 010h
push 0FFFFh
push 036003h
push eax
push 029h
push esi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 018h
cmp eax, esi
je short loc_80a962
pop edi
xor eax, eax
pop esi
ret
loc_80a962:
lea eax, [esp + 0Ch]
push 4
push eax
push esi
mov dword ptr [esp + 018h], 1
call near ptr _RwStreamWriteInt32
add esp, 0Ch
cmp eax, esi
je short loc_80a983
pop edi
xor eax, eax
pop esi
ret
loc_80a983:
push esi
push edi
call near ptr __rwStringStreamWrite
sub eax, edi
add esp, 8
neg eax
sbb eax, eax
not eax
and eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
