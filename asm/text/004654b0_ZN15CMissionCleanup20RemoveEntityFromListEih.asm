.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN9CPhysical15AddToMovingListEv:near
extern dummy_4633E0:near
public _ZN15CMissionCleanup20RemoveEntityFromListEih
public loc_4654c1
public loc_465509
public loc_465524
public loc_46553d
public loc_465569
public loc_465579
.text segment byte public use32 'CODE'
_ZN15CMissionCleanup20RemoveEntityFromListEih:
push ecx
push ebp
push esi
mov ebp, ecx
push edi
lea edi, [ebp + 4]
mov dword ptr [esp + 0Ch], 04Bh
loc_4654c1:
mov al, byte ptr [edi - 4]
cmp al, byte ptr [esp + 018h]
jne near ptr loc_465579
mov ecx, dword ptr [edi]
cmp ecx, dword ptr [esp + 014h]
jne near ptr loc_465579
test al, al
je near ptr loc_465569
movzx eax, al
dec eax
je short loc_465524
dec eax
je short loc_465509
dec eax
jne short loc_465569
mov edx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov esi, dword ptr [edx + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [esi + eax*1], cl
jne short loc_465569
imul eax, eax, 019Ch
jmp short loc_46553d
loc_465509:
mov edx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov esi, dword ptr [edx + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [esi + eax*1], cl
jne short loc_465569
imul eax, eax, 07C4h
jmp short loc_46553d
loc_465524:
mov edx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov esi, dword ptr [edx + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [esi + eax*1], cl
jne short loc_465569
imul eax, eax, 0A18h
loc_46553d:
add eax, dword ptr [edx]
mov esi, eax
test esi, esi
je short loc_465569
mov eax, dword ptr [esi + 01Ch]
test eax, 040000h
je short loc_465569
and eax, 0FFFBFFFFh
mov ecx, esi
mov dword ptr [esi + 01Ch], eax
call near ptr dummy_4633E0
test al, al
jne short loc_465569
mov ecx, esi
call near ptr _ZN9CPhysical15AddToMovingListEv
loc_465569:
mov dword ptr [edi], 0
mov byte ptr [edi - 4], 0
dec byte ptr [ebp + 0258h]
loc_465579:
mov eax, dword ptr [esp + 0Ch]
add edi, 8
dec eax
mov dword ptr [esp + 0Ch], eax
jne near ptr loc_4654c1
pop edi
pop esi
pop ebp
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
