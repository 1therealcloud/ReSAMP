.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CDummyC2Ev:near
extern _ZN7CEntity16AttachToRwObjectEP8RwObjectb:near
extern _ZN7CEntity18DetachFromRwObjectEv:near
extern _ZN7CEntity21SetModelIndexNoCreateEj:near
extern _ZN9CIplStore13IncludeEntityEiP7CEntity:near
extern _ZTV12CDummyObject:byte
extern _eh_handler_59ea20:near
public _ZN12CDummyObjectC2EP7CObject
public loc_59ea72
.text segment byte public use32 'CODE'
_ZN12CDummyObjectC2EP7CObject:
push -1
push offset _eh_handler_59ea20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN6CDummyC2Ev
mov edi, dword ptr [esp + 01Ch]
mov dword ptr [esi], offset _ZTV12CDummyObject
movsx eax, word ptr [edi + 022h]
push eax
mov ecx, esi
mov dword ptr [esp + 018h], 0
call near ptr _ZN7CEntity21SetModelIndexNoCreateEj
mov eax, dword ptr [edi + 018h]
test eax, eax
je short loc_59ea72
push 1
push eax
mov ecx, esi
call near ptr _ZN7CEntity16AttachToRwObjectEP8RwObjectb
loc_59ea72:
mov ecx, edi
call near ptr _ZN7CEntity18DetachFromRwObjectEv
mov cl, byte ptr [edi + 02Eh]
movzx eax, cl
mov byte ptr [esi + 02Eh], cl
mov dl, byte ptr [edi + 02Fh]
push esi
push eax
mov byte ptr [esi + 02Fh], dl
call near ptr _ZN9CIplStore13IncludeEntityEiP7CEntity
mov ecx, dword ptr [esp + 014h]
add esp, 8
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
