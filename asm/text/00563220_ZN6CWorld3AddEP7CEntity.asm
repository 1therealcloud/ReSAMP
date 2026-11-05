.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN9CPhysical15AddToMovingListEv:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
public _ZN6CWorld3AddEP7CEntity
public loc_563241
public loc_563249
public loc_56327a
.text segment byte public use32 'CODE'
_ZN6CWorld3AddEP7CEntity:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_563249
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_563241
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_563249
loc_563241:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_563249:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
je short loc_56327a
cmp al, 5
je short loc_56327a
mov eax, dword ptr [esi + 01Ch]
test al, 4
jne short loc_56327a
test eax, 040000h
jne short loc_56327a
mov ecx, esi
pop esi
jmp near ptr _ZN9CPhysical15AddToMovingListEv
loc_56327a:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
