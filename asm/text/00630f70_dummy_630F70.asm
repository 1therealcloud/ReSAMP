.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_5a81b0:near
public dummy_630F70
public loc_630fd0
.text segment byte public use32 'CODE'
dummy_630F70:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
push 1
mov ecx, edi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 05Ch]
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push -1
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 010h], eax
mov byte ptr [esi + 014h], 1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
jne short loc_630fd0
call near ptr sub_5a81b0
cmp eax, 037h
jne short loc_630fd0
mov edx, dword ptr [edi + 018h]
push 040800000h
push 0Ah
push 04Ch
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
pop edi
mov dword ptr [esi + 018h], eax
pop esi
ret 4
loc_630fd0:
mov eax, dword ptr [edi + 018h]
push 040800000h
push 0Ah
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
pop edi
mov dword ptr [esi + 018h], eax
pop esi
ret 4
db 090h,090h,090h
.text ends
end
