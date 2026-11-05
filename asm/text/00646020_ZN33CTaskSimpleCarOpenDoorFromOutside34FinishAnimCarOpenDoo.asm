.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_645FA0:near
public _ZN33CTaskSimpleCarOpenDoorFromOutside34FinishAnimCarOpenDoorFromOutsideCBEP21CAnimBlendAssociationPv
.text segment byte public use32 'CODE'
_ZN33CTaskSimpleCarOpenDoorFromOutside34FinishAnimCarOpenDoorFromOutsideCBEP21CAnimBlendAssociationPv:
push ecx
push esi
mov esi, dword ptr [esp + 010h]
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 8]
push ecx
mov ecx, esi
mov dword ptr [esi + 0Ch], 0
mov byte ptr [esi + 8], 1
call near ptr dummy_645FA0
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
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
