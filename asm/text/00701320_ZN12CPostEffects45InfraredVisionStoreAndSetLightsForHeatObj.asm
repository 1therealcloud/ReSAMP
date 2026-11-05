.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z45StoreAndSetLightsForInfraredVisionHeatObjectsv:near
extern _ZN12CPostEffects13m_bInCutsceneE:byte
extern _ZN12CPostEffects17m_bInfraredVisionE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fOne:byte
extern fZero:byte
extern unk_858fc4:byte
extern unk_8d50bc:byte
extern unk_8d50c0:byte
extern unk_8d50c4:byte
extern unk_8d50c8:byte
public _ZN12CPostEffects45InfraredVisionStoreAndSetLightsForHeatObjectsEP4CPed
public loc_70137b
public loc_7013aa
public loc_7013e1
public loc_701402
.text segment byte public use32 'CODE'
_ZN12CPostEffects45InfraredVisionStoreAndSetLightsForHeatObjectsEP4CPed:
push ecx
mov al, byte ptr ds:[_ZN12CPostEffects17m_bInfraredVisionE]
test al, al
je near ptr loc_701402
mov al, byte ptr ds:[_ZN12CPostEffects13m_bInCutsceneE]
test al, al
jne near ptr loc_701402
mov ecx, dword ptr [esp + 8]
cmp dword ptr [ecx + 0530h], 037h
push ebx
mov ebx, dword ptr ds:[unk_8d50c4]
push ebp
mov ebp, dword ptr ds:[unk_8d50c8]
push esi
mov esi, dword ptr ds:[unk_8d50bc]
push edi
mov edi, dword ptr ds:[unk_8d50c0]
jne short loc_7013e1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, dword ptr [ecx + 0750h]
mov dword ptr [esp + 010h], eax
jns short loc_70137b
neg eax
mov dword ptr [esp + 010h], eax
loc_70137b:
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858fc4]
fld dword ptr ds:[unk_8d50bc]
fsub st(0), st(1)
fst dword ptr ds:[unk_8d50bc]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_7013aa
mov dword ptr ds:[unk_8d50bc], 0
loc_7013aa:
fld dword ptr ds:[unk_8d50c4]
mov dword ptr ds:[unk_8d50c0], 0
fadd st(0), st(1)
fstp dword ptr ds:[unk_8d50c4]
fstp st(0)
fld dword ptr ds:[unk_8d50c4]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_7013e1
mov dword ptr ds:[unk_8d50c4], 03F800000h
loc_7013e1:
call near ptr _Z45StoreAndSetLightsForInfraredVisionHeatObjectsv
mov dword ptr ds:[unk_8d50c0], edi
pop edi
mov dword ptr ds:[unk_8d50bc], esi
pop esi
mov dword ptr ds:[unk_8d50c8], ebp
pop ebp
mov dword ptr ds:[unk_8d50c4], ebx
pop ebx
loc_701402:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
