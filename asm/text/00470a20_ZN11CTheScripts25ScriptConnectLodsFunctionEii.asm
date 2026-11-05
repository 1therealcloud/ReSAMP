.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity16SetupBigBuildingEv:near
public _ZN11CTheScripts25ScriptConnectLodsFunctionEii
public loc_470a45
public loc_470a47
public loc_470a63
public loc_470a65
.text segment byte public use32 'CODE'
_ZN11CTheScripts25ScriptConnectLodsFunctionEii:
mov ecx, dword ptr [esp + 4]
push ebx
push esi
mov esi, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov edx, dword ptr [esi + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [eax + edx*1], cl
jne short loc_470a45
mov ecx, dword ptr [esi]
imul eax, eax, 019Ch
add eax, ecx
jmp short loc_470a47
loc_470a45:
xor eax, eax
loc_470a47:
mov ebx, dword ptr [esp + 010h]
mov ecx, ebx
sar ecx, 8
cmp byte ptr [edx + ecx*1], bl
jne short loc_470a63
mov edx, dword ptr [esi]
imul ecx, ecx, 019Ch
add ecx, edx
mov esi, ecx
jmp short loc_470a65
loc_470a63:
xor esi, esi
loc_470a65:
mov dword ptr [eax + 030h], esi
mov al, byte ptr [esi + 034h]
inc al
push esi
mov byte ptr [esi + 034h], al
call near ptr _ZN6CWorld6RemoveEP7CEntity
add esp, 4
mov ecx, esi
call near ptr _ZN7CEntity16SetupBigBuildingEv
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
pop esi
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
