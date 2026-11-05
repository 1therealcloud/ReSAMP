.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CDamageManager13SetDoorStatusEij:near
extern _ZNK14CDamageManager13GetDoorStatusEi:near
extern sub_648100:near
public _ZN28CTaskSimpleCarSlowDragPedOut29FinishAnimCarSlowDragPedOutCBEP21CAnimBlendAssociationPv
public loc_6481c6
public loc_648201
public loc_648227
.text segment byte public use32 'CODE'
_ZN28CTaskSimpleCarSlowDragPedOut29FinishAnimCarSlowDragPedOutCBEP21CAnimBlendAssociationPv:
push ecx
push esi
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 010h]
test eax, eax
mov byte ptr [esi + 8], 1
mov dword ptr [esi + 0Ch], 0
je short loc_6481c6
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 8]
push ecx
mov ecx, esi
call near ptr sub_648100
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx]
push 03F800000h
push eax
mov eax, dword ptr [esp + 0Ch]
push eax
mov eax, dword ptr [esi + 014h]
push eax
push 0
call dword ptr [edx + 070h]
loc_6481c6:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_648227
mov ecx, dword ptr [eax + 0590h]
test ecx, ecx
jne short loc_648227
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [eax + 05A0h]
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
test eax, eax
je short loc_648201
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 010h]
push edx
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
cmp eax, 2
jne short loc_648227
loc_648201:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 010h]
push eax
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
mov ecx, dword ptr [esi + 014h]
inc eax
push eax
push ecx
mov ecx, dword ptr [esi + 010h]
add ecx, 05A0h
call near ptr _ZN14CDamageManager13SetDoorStatusEij
loc_648227:
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
