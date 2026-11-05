.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z17FindPlayerVehicleib:near
extern _ZN11CTheScripts24bDrawSubtitlesBeforeFadeE:byte
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
extern _ZN4CHud12DrawAreaNameEv:near
extern _ZN4CHud12m_BigMessageE:byte
extern _ZN4CHud13DrawSubtitlesEv:near
extern _ZN4CHud14DrawScriptTextEh:near
extern _ZN4CHud16DrawMissionTitleEv:near
extern _ZN4CHud17DrawOddJobMessageEh:near
extern _ZN4CHud26bScriptDontDisplayAreaNameE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN7CReplay4ModeE:byte
extern _ZN7CWeapon13ms_bTakePhotoE:byte
extern unk_b6f065:byte
extern unk_ba67a4:byte
public _ZN4CHud13DrawAfterFadeEv
public loc_58d51e
public loc_58d547
public loc_58d55a
public loc_58d568
public loc_58d575
.text segment byte public use32 'CODE'
_ZN4CHud13DrawAfterFadeEv:
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 9
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 3
push 2
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [edx + 020h]
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
add esp, 018h
test al, al
jne near ptr loc_58d575
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je near ptr loc_58d575
mov al, byte ptr ds:[_ZN7CWeapon13ms_bTakePhotoE]
test al, al
jne near ptr loc_58d575
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_58d51e
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 4
je short loc_58d547
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 3
je short loc_58d547
loc_58d51e:
mov al, byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE]
test al, al
jne short loc_58d547
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne short loc_58d547
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne short loc_58d547
mov al, byte ptr ds:[_ZN4CHud26bScriptDontDisplayAreaNameE]
test al, al
jne short loc_58d547
call near ptr _ZN4CHud12DrawAreaNameEv
loc_58d547:
mov al, byte ptr ds:[_ZN4CHud12m_BigMessageE]
test al, al
jne short loc_58d55a
push 0
call near ptr _ZN4CHud14DrawScriptTextEh
add esp, 4
loc_58d55a:
mov al, byte ptr ds:[_ZN11CTheScripts24bDrawSubtitlesBeforeFadeE]
test al, al
jne short loc_58d568
call near ptr _ZN4CHud13DrawSubtitlesEv
loc_58d568:
call near ptr _ZN4CHud16DrawMissionTitleEv
push 0
call near ptr _ZN4CHud17DrawOddJobMessageEh
pop ecx
loc_58d575:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
