.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed11SetPedStateE9ePedState:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
public CTaskSimpleDie__m18
public loc_62fbb5
public loc_62fbe0
public loc_62fc02
.text segment byte public use32 'CODE'
CTaskSimpleDie__m18:
cmp dword ptr [esp + 8], 2
jne short loc_62fbe0
mov eax, dword ptr [ecx + 024h]
test eax, eax
je short loc_62fbb5
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_62fbb5:
push esi
mov esi, dword ptr [esp + 8]
push 1
mov ecx, esi
call near ptr _ZN4CPed11SetPedStateE9ePedState
push 1
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 05Ch]
and dword ptr [esi + 0478h], 0FFFFFFDFh
mov al, 1
pop esi
ret 0Ch
loc_62fbe0:
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je short loc_62fc02
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
cmp eax, 0Ah
jne short loc_62fc02
mov eax, dword ptr [esp + 4]
and dword ptr [eax + 0478h], 0FFFFFFDFh
mov al, 1
ret 0Ch
loc_62fc02:
xor al, al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
