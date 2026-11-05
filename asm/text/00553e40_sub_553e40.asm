.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Scene:byte
extern _Z36SetLightColoursForPedsCarsAndObjectsf:near
extern _Z36WorldReplaceNormalLightsWithScorchedP7RpWorldf:near
extern _ZN12CPointLights29GenerateLightsAffectingObjectEPK7CVectorPfP7CEntity:near
extern _ZN14CCarFXRenderer20SetFxEnvMapLightMultEf:near
extern _ZNK9CPhysical18GetLightingFromColEb:near
extern fOne:byte
extern unk_863e08:byte
public sub_553e40
public loc_553e79
public loc_553e85
public loc_553e88
.text segment byte public use32 'CODE'
sub_553e40:
sub esp, 010h
push esi
push 03F800000h
call near ptr _ZN14CCarFXRenderer20SetFxEnvMapLightMultEf
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 040h]
add esp, 4
test eax, 020000000h
je short loc_553e79
mov eax, dword ptr ds:[Scene]
push 03E3851ECh
push eax
call near ptr _Z36WorldReplaceNormalLightsWithScorchedP7RpWorldf
add esp, 8
xor al, al
pop esi
add esp, 010h
ret
loc_553e79:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_553e85
add eax, 030h
jmp short loc_553e88
loc_553e85:
lea eax, [esi + 4]
loc_553e88:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 8], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 0Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], eax
lea eax, [esi + 0130h]
push esi
push eax
lea ecx, [esp + 010h]
push ecx
mov dword ptr [eax], 0
call near ptr _ZN12CPointLights29GenerateLightsAffectingObjectEPK7CVectorPfP7CEntity
fstp dword ptr [esp + 024h]
fld dword ptr ds:[fOne]
add esp, 0Ch
fsub dword ptr ds:[unk_863e08]
push 1
mov ecx, esi
fstp dword ptr [esp + 8]
call near ptr _ZNK9CPhysical18GetLightingFromColEb
fmul dword ptr [esp + 4]
fadd dword ptr ds:[unk_863e08]
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
mov esi, dword ptr [esp + 018h]
push esi
call near ptr _ZN14CCarFXRenderer20SetFxEnvMapLightMultEf
push esi
call near ptr _Z36SetLightColoursForPedsCarsAndObjectsf
add esp, 8
mov al, 1
pop esi
add esp, 010h
ret
.text ends
end
