.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveSeekEntity__ctor:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_695c20:near
extern unk_859e30:byte
extern unk_859e34:byte
public CTaskComplexSeekEntityAiming__m20
public loc_695c9f
public loc_695cfc
public loc_695d11
.text segment byte public use32 'CODE'
CTaskComplexSeekEntityAiming__m20:
push -1
push offset _eh_handler_695c20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0CBh
je short loc_695c9f
cmp eax, 038Bh
jne near ptr loc_695d11
cmp dword ptr [esi + 0Ch], edi
je near ptr loc_695cfc
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
cmp eax, edi
mov dword ptr [esp + 014h], edi
je near ptr loc_695cfc
push 041000000h
push edi
push edi
push 07D0h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_695c9f:
cmp dword ptr [esi + 0Ch], edi
je short loc_695cfc
push 04Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
cmp eax, edi
mov dword ptr [esp + 014h], 1
je short loc_695cfc
mov ecx, dword ptr ds:[unk_859e34]
mov edx, dword ptr ds:[unk_859e30]
push 1
push 1
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push 03E8h
push 0C350h
push edx
mov ecx, eax
call near ptr CTaskComplexMoveSeekEntity__ctor
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_695cfc:
pop edi
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_695d11:
mov ecx, dword ptr [esp + 0Ch]
mov eax, edi
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
