.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed12CanBeDeletedEv:near
extern _ZN6CWorld27FindObjectsIntersectingCubeERK7CVectorS2_PssPP7CEntitybbbbb:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CObject12CanBeDeletedEv:near
extern _ZNK8CVehicle12CanBeDeletedEv:near
public _ZN11CRoadBlocks28ClearSpaceForRoadBlockObjectE7CVectorS0_
public loc_46105c
public loc_461070
public loc_461098
public loc_4610ac
public loc_4610cb
public loc_4610dc
public loc_4610e4
public loc_4610ec
public loc_4610f7
.text segment byte public use32 'CODE'
_ZN11CRoadBlocks28ClearSpaceForRoadBlockObjectE7CVectorS0_:
sub esp, 0Ch
push 0
push 1
push 1
push 1
push 0
lea eax, [esp + 018h]
push eax
push 2
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 03Ch]
push edx
lea eax, [esp + 034h]
push eax
call near ptr _ZN6CWorld27FindObjectsIntersectingCubeERK7CVectorS2_PssPP7CEntitybbbbb
mov ax, word ptr [esp + 028h]
add esp, 028h
db 066h,03Dh,02h,00h ; cmp ax, 2
jle short loc_46105c
xor al, al
add esp, 0Ch
ret
loc_46105c:
test ax, ax
push esi
push edi
jle near ptr loc_4610e4
xor edi, edi
test ax, ax
jle short loc_4610e4
mov edi, edi
loc_461070:
movsx ecx, di
mov esi, dword ptr [esp + ecx*4 + 0Ch]
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 2
jne short loc_461098
mov ecx, esi
call near ptr _ZNK8CVehicle12CanBeDeletedEv
test al, al
je short loc_461098
test byte ptr [esi + 042Ah], 010h
jne short loc_4610dc
jmp short loc_4610cb
loc_461098:
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 3
jne short loc_4610ac
mov ecx, esi
call near ptr _ZN4CPed12CanBeDeletedEv
test al, al
jne short loc_4610cb
loc_4610ac:
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 4
jne short loc_4610ec
cmp byte ptr [esi + 013Ch], 1
je short loc_4610ec
mov ecx, esi
call near ptr _ZN7CObject12CanBeDeletedEv
test al, al
je short loc_4610ec
loc_4610cb:
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
loc_4610dc:
inc edi
cmp di, word ptr [esp + 8]
jl short loc_461070
loc_4610e4:
pop edi
mov al, 1
pop esi
add esp, 0Ch
ret
loc_4610ec:
pop edi
xor al, al
pop esi
add esp, 0Ch
ret
db 090h,090h,090h
loc_4610f7:
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
