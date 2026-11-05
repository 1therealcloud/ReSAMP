.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern JustLoadedDontFadeInYet:byte
extern StillToFadeOut:byte
extern TheCamera:byte
extern TheText:byte
extern _ZN10CCollision25SortOutCollisionAfterLoadEv:near
extern _ZN10CStreaming18LoadSceneCollisionERK7CVector:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN10CStreaming28RemoveInappropriatePedModelsEv:near
extern _ZN10CStreaming9LoadSceneERK7CVector:near
extern _ZN11CTagManager15UpdateNumTaggedEv:near
extern _ZN11CTheScripts7ProcessEv:near
extern _ZN5CGame12TidyUpMemoryEbb:near
extern _ZN5CText4LoadEh:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CCamera4FadeEfs:near
extern _ZN8CClothes13RebuildPlayerEP10CPlayerPedb:near
extern _ZN9CGangWars15bGangWarsActiveE:byte
extern _ZN9CGangWars16bTrainingMissionE:byte
extern _ZN9CGangWars34ClearSpecificZonesToTriggerGangWarEv:near
extern _ZN9CPopCycle6UpdateEv:near
extern _ZN9CTheZones24FillZonesWithGangColoursEb:near
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN19CGenericGameStorage34DoGameSpecificStuffAfterSucessLoadEv
public loc_618eaf
public loc_618eb4
public loc_618ecb
public loc_618ed0
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage34DoGameSpecificStuffAfterSucessLoadEv:
push 0
mov ecx, offset TheText
call near ptr _ZN5CText4LoadEh
call near ptr _ZN10CCollision25SortOutCollisionAfterLoadEv
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_618eaf
add eax, 030h
jmp short loc_618eb4
loc_618eaf:
mov eax, offset unk_b6f02c
loc_618eb4:
push eax
call near ptr _ZN10CStreaming18LoadSceneCollisionERK7CVector
mov eax, dword ptr ds:[unk_b6f03c]
add esp, 4
test eax, eax
je short loc_618ecb
add eax, 030h
jmp short loc_618ed0
loc_618ecb:
mov eax, offset unk_b6f02c
loc_618ed0:
push eax
call near ptr _ZN10CStreaming9LoadSceneERK7CVector
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
push 0
push 1
call near ptr _ZN5CGame12TidyUpMemoryEbb
add esp, 010h
push 0
push 0
mov ecx, offset TheCamera
mov byte ptr ds:[StillToFadeOut], 1
mov byte ptr ds:[JustLoadedDontFadeInYet], 1
call near ptr _ZN7CCamera4FadeEfs
call near ptr _ZN11CTheScripts7ProcessEv
call near ptr _ZN11CTagManager15UpdateNumTaggedEv
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
push 0
push eax
call near ptr _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
call near ptr _ZN9CPopCycle6UpdateEv
call near ptr _ZN10CStreaming28RemoveInappropriatePedModelsEv
call near ptr _ZN9CGangWars34ClearSpecificZonesToTriggerGangWarEv
xor ecx, ecx
mov cl, byte ptr ds:[_ZN9CGangWars15bGangWarsActiveE]
mov byte ptr ds:[_ZN9CGangWars16bTrainingMissionE], 0
push ecx
call near ptr _ZN9CTheZones24FillZonesWithGangColoursEb
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
