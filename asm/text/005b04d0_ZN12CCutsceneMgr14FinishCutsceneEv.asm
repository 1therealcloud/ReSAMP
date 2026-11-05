.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _?CSDatFileLoaded:byte
extern _Z13FindPlayerPedi:near
extern _ZN11CPlayerInfo14MakePlayerSafeEbf:near
extern _ZN12CCutsceneMgr16ms_cutsceneTimerE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CCamera14FinishCutsceneEv:near
extern _ZN7CCamera21GetCutSceneFinishTimeEv:near
extern unk_858c54:byte
extern unk_858cdc:byte
public _ZN12CCutsceneMgr14FinishCutsceneEv
public loc_5b04f6
public loc_5b050c
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr14FinishCutsceneEv:
push ecx
mov al, byte ptr ds:[_?CSDatFileLoaded]
test al, al
je short loc_5b050c
mov ecx, offset TheCamera
call near ptr _ZN7CCamera21GetCutSceneFinishTimeEv
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_5b04f6
fadd dword ptr ds:[unk_858c54]
loc_5b04f6:
fmul dword ptr ds:[unk_858cdc]
mov ecx, offset TheCamera
fstp dword ptr ds:[_ZN12CCutsceneMgr16ms_cutsceneTimerE]
call near ptr _ZN7CCamera14FinishCutsceneEv
loc_5b050c:
push -1
call near ptr _Z13FindPlayerPedi
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov edx, dword ptr [eax + 01Ch]
imul ecx, ecx, 0190h
add esp, 4
push 0461C4000h
or edx, 080h
add ecx, offset _ZN6CWorld7PlayersE
push 0
mov dword ptr [eax + 01Ch], edx
call near ptr _ZN11CPlayerInfo14MakePlayerSafeEbf
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
