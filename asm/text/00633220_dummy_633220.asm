.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public dummy_633220
public loc_633239
.text segment byte public use32 'CODE'
dummy_633220:
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
push edi
lea edi, [esi + 010h]
xor ebx, ebx
cmp ecx, ebx
je short loc_633239
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], ebx
loc_633239:
pop edi
mov byte ptr [esi + 014h], bl
mov dword ptr [esi + 018h], ebx
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
