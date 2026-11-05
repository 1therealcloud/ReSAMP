.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern __rwStreamWriteVersionedChunkHeader:near
extern unk_c978a8:byte
public __rpSkinGeometryNativeWrite
public loc_7c886c
public loc_7c8883
.text segment byte public use32 'CODE'
__rpSkinGeometryNativeWrite:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
push 0FFFFh
push 036003h
push -0Ch
push 1
push esi
mov dword ptr [esp + 018h], 9
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_7c886c
pop esi
pop ecx
ret
loc_7c886c:
lea eax, [esp + 4]
push 4
push eax
push esi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7c8883
pop esi
pop ecx
ret
loc_7c8883:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr ds:[unk_c978a8]
push 4
mov eax, dword ptr [edx + ecx*1]
push eax
push esi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
neg eax
sbb eax, eax
and eax, esi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
