.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts25GetActualScriptThingIndexEih:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_a94d68:byte
public _attachSearchlight
public loc_493537
public loc_49354d
public loc_49355d
public loc_49356d
public loc_49357d
public loc_49358d
public loc_49359d
public loc_49359f
.text segment byte public use32 'CODE'
_attachSearchlight:
mov eax, dword ptr [esp + 4]
push 2
push eax
call near ptr _ZN11CTheScripts25GetActualScriptThingIndexEih
add esp, 8
test eax, eax
jl near ptr loc_49359f
mov ecx, dword ptr [esp + 014h]
imul eax, eax, 07Ch
mov edx, dword ptr [esp + 018h]
add eax, offset unk_a94d68
push esi
mov esi, eax
mov eax, dword ptr [esp + 020h]
push edi
lea edi, [esi + 044h]
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], edx
mov dword ptr [esi + 010h], eax
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_493537
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_493537:
mov ecx, dword ptr [esi + 04Ch]
test ecx, ecx
mov dword ptr [edi], 0
lea edi, [esi + 04Ch]
je short loc_49354d
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_49354d:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
mov dword ptr [edi], ecx
je short loc_49355d
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_49355d:
mov ecx, dword ptr [esi + 050h]
test ecx, ecx
lea edi, [esi + 050h]
je short loc_49356d
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_49356d:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
mov dword ptr [edi], ecx
je short loc_49357d
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_49357d:
mov ecx, dword ptr [esi + 054h]
add esi, 054h
test ecx, ecx
je short loc_49358d
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_49358d:
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
mov dword ptr [esi], ecx
je short loc_49359d
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_49359d:
pop edi
pop esi
loc_49359f:
ret
.text ends
end
