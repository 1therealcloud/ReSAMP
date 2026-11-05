.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN16cHandlingDataMgr14GetBoatPointerEh:near
extern mod_HandlingManager:byte
public sub_509ca0
public loc_509cd6
.text segment byte public use32 'CODE'
sub_509ca0:
mov eax, dword ptr [ecx + 021Ch]
test eax, eax
je short loc_509cd6
movsx eax, word ptr [eax + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx eax, word ptr [ecx + 04Ah]
push eax
mov ecx, offset mod_HandlingManager
call near ptr _ZN16cHandlingDataMgr14GetBoatPointerEh
test eax, eax
je short loc_509cd6
mov edx, dword ptr [eax + 020h]
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], edx
mov al, 1
ret 4
loc_509cd6:
xor al, al
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
