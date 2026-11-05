.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_646410:near
public _ZN33CTaskSimpleCarCloseDoorFromInside34FinishAnimCarCloseDoorFromInsideCBEP21CAnimBlendAssociationPv
public loc_6464cf
public loc_6464dd
.text segment byte public use32 'CODE'
_ZN33CTaskSimpleCarCloseDoorFromInside34FinishAnimCarCloseDoorFromInsideCBEP21CAnimBlendAssociationPv:
push ecx
push esi
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 010h]
test eax, eax
mov byte ptr [esi + 8], 1
je short loc_6464cf
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 8]
push ecx
mov ecx, esi
call near ptr sub_646410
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
loc_6464cf:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_6464dd
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_6464dd:
mov dword ptr [esi + 0Ch], 0
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
