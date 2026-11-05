.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern unk_b6f081:byte
extern unk_b6f3b8:byte
extern unk_b6f980:byte
public _ZN7CCamera56SetCameraDirectlyBehindForFollowPed_ForAPed_CamOnAStringEP4CPed
public loc_50bdd9
public loc_50be24
.text segment byte public use32 'CODE'
_ZN7CCamera56SetCameraDirectlyBehindForFollowPed_ForAPed_CamOnAStringEP4CPed:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
test edi, edi
mov esi, ecx
je short loc_50be24
mov byte ptr [esi + 01Ah], 1
mov byte ptr [esi + 02Bh], 0
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
lea eax, [eax + unk_b6f3b8]
mov dword ptr ds:[unk_b6f980], edi
mov ecx, dword ptr [eax]
test ecx, ecx
je short loc_50bdd9
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50bdd9:
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov dword ptr [eax + unk_b6f3b8], edi
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov ecx, dword ptr [eax + unk_b6f3b8]
lea eax, [eax + unk_b6f3b8]
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov edi, dword ptr [edi + 014h]
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [edi + 010h]
push ecx
push edx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esi + 0120h]
add esp, 8
loc_50be24:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
