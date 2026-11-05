.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleRunAnim__setAnim:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
public ?processPed@CTaskSimpleRunAnim@@UAE_NPAVCPed@@@Z
public loc_61bacf
public loc_61baf7
public loc_61baf8
.text segment byte public use32 'CODE'
?processPed@CTaskSimpleRunAnim@@UAE_NPAVCPed@@@Z:
push esi
mov esi, ecx
test byte ptr [esi + 0Ch], 1
je short loc_61bacf
mov al, 1
pop esi
ret 4
loc_61bacf:
mov eax, dword ptr [esi + 8]
test eax, eax
jne short loc_61baf8
mov eax, dword ptr [esi + 014h]
push edi
mov edi, dword ptr [esp + 0Ch]
mov ecx, dword ptr [edi + 018h]
push eax
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_61baf7
push edi
mov ecx, esi
call near ptr CTaskSimpleRunAnim__setAnim
loc_61baf7:
pop edi
loc_61baf8:
mov al, byte ptr [esi + 0Ch]
and al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
