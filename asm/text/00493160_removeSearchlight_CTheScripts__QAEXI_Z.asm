.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts25GetActualScriptThingIndexEih:near
extern _ZN11CTheScripts26NumberOfScriptSearchLightsE:byte
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_a94d68:byte
extern unk_a94d69:byte
extern unk_a94d6a:byte
extern unk_a94d6b:byte
extern unk_a94d70:byte
extern unk_a94d74:byte
extern unk_a94d78:byte
extern unk_a94d7c:byte
extern unk_a94d80:byte
extern unk_a94d84:byte
extern unk_a94d88:byte
extern unk_a94d8c:byte
extern unk_a94d90:byte
extern unk_a94d94:byte
extern unk_a94d98:byte
extern unk_a94d9c:byte
extern unk_a94da0:byte
extern unk_a94da4:byte
extern unk_a94da8:byte
extern unk_a94dac:byte
extern unk_a94db0:byte
extern unk_a94db4:byte
extern unk_a94db8:byte
extern unk_a94dbc:byte
public ?removeSearchlight@CTheScripts@@QAEXI@Z
public loc_49320b
public loc_493223
public loc_49323b
public loc_493253
public loc_49326b
public loc_493277
.text segment byte public use32 'CODE'
?removeSearchlight@CTheScripts@@QAEXI@Z:
mov eax, dword ptr [esp + 4]
push 2
push eax
call near ptr _ZN11CTheScripts25GetActualScriptThingIndexEih
add esp, 8
cmp eax, -1
je near ptr loc_493277
push ebx
xor ebx, ebx
push esi
mov esi, eax
imul esi, esi, 07Ch
mov byte ptr [esi + unk_a94d68], bl
mov byte ptr [esi + unk_a94d69], bl
mov byte ptr [esi + unk_a94d6a], 1
mov byte ptr [esi + unk_a94d6b], bl
mov dword ptr [esi + unk_a94d70], ebx
mov dword ptr [esi + unk_a94d74], ebx
mov dword ptr [esi + unk_a94d78], ebx
mov dword ptr [esi + unk_a94d7c], ebx
mov dword ptr [esi + unk_a94d80], ebx
mov dword ptr [esi + unk_a94d84], ebx
mov dword ptr [esi + unk_a94d88], ebx
mov dword ptr [esi + unk_a94d8c], ebx
mov dword ptr [esi + unk_a94d90], ebx
mov dword ptr [esi + unk_a94d94], ebx
mov dword ptr [esi + unk_a94d98], ebx
push edi
mov dword ptr [esi + unk_a94d9c], ebx
mov dword ptr [esi + unk_a94da0], ebx
mov dword ptr [esi + unk_a94da4], ebx
mov ecx, dword ptr [esi + unk_a94db0]
cmp ecx, ebx
lea edi, [esi + unk_a94db0]
mov dword ptr [esi + unk_a94da8], ebx
je short loc_49320b
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_49320b:
mov ecx, dword ptr [esi + unk_a94dac]
cmp ecx, ebx
mov dword ptr [edi], ebx
lea edi, [esi + unk_a94dac]
je short loc_493223
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_493223:
mov ecx, dword ptr [esi + unk_a94db4]
cmp ecx, ebx
mov dword ptr [edi], ebx
lea edi, [esi + unk_a94db4]
je short loc_49323b
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_49323b:
mov ecx, dword ptr [esi + unk_a94db8]
cmp ecx, ebx
mov dword ptr [edi], ebx
lea edi, [esi + unk_a94db8]
je short loc_493253
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_493253:
mov ecx, dword ptr [esi + unk_a94dbc]
cmp ecx, ebx
lea esi, [esi + unk_a94dbc]
mov dword ptr [edi], ebx
je short loc_49326b
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_49326b:
dec word ptr ds:[_ZN11CTheScripts26NumberOfScriptSearchLightsE]
pop edi
mov dword ptr [esi], ebx
pop esi
pop ebx
loc_493277:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
