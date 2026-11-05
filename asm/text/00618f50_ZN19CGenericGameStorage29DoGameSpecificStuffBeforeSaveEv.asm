.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CGameLogic8PassTimeEj:near
extern _ZN10CPlayerPed14SetWantedLevelEi:near
extern _ZN10CPlayerPed17ResetSprintEnergyEv:near
extern _ZN5CGame12TidyUpMemoryEbb:near
extern _ZN6CRopes8ShutdownEv:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN8CPickups19RemovePickupObjectsEv:near
extern _ZN9CGangWars10EndGangWarEb:near
extern unk_b7cedc:byte
extern unk_b7cee7:byte
public _ZN19CGenericGameStorage29DoGameSpecificStuffBeforeSaveEv
public loc_618f6d
public loc_618f75
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage29DoGameSpecificStuffBeforeSaveEv:
push ecx
call near ptr _ZN6CRopes8ShutdownEv
call near ptr _ZN8CPickups19RemovePickupObjectsEv
mov al, byte ptr ds:[unk_b7cee7]
cmp al, 0C8h
jae short loc_618f6d
movzx eax, al
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
jmp short loc_618f75
loc_618f6d:
db 0C7h,044h,024h,00h,0C8h,00h,00h,00h ; mov dword ptr [esp], 0xc8
loc_618f75:
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
mov ecx, dword ptr ds:[_ZN6CWorld7PlayersE]
push 0
fstp dword ptr [ecx + 0540h]
call near ptr _ZN9CGangWars10EndGangWarEb
push 03F800000h
push 088h
call near ptr _ZN6CStats13IncrementStatEtf
push 0168h
call near ptr _ZN10CGameLogic8PassTimeEj
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
push -1
mov word ptr [edx + unk_b7cedc], 0
call near ptr _Z13FindPlayerPedi
add esp, 014h
mov ecx, eax
call near ptr _ZN10CPlayerPed17ResetSprintEnergyEv
push 0
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed14SetWantedLevelEi
push 0
push 1
call near ptr _ZN5CGame12TidyUpMemoryEbb
add esp, 0Ch
ret
db 090h,090h,090h,090h
.text ends
end
