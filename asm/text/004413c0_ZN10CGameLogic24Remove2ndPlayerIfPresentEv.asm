.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic18n2PlayerPedInFocusE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN8CClothes13RebuildPlayerEP10CPlayerPedb:near
extern unk_b7cf28:byte
public _ZN10CGameLogic24Remove2ndPlayerIfPresentEv
public loc_4413e2
public loc_441414
.text segment byte public use32 'CODE'
_ZN10CGameLogic24Remove2ndPlayerIfPresentEv:
mov eax, dword ptr ds:[unk_b7cf28]
test eax, eax
je short loc_441414
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr ds:[unk_b7cf28]
add esp, 4
test ecx, ecx
je short loc_4413e2
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4413e2:
mov ecx, dword ptr ds:[_ZN6CWorld7PlayersE]
push 0
push ecx
mov dword ptr ds:[unk_b7cf28], 0
call near ptr _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
mov ecx, dword ptr [eax + 0474h]
add esp, 8
and ecx, 0E7FFFFFFh
mov dword ptr [eax + 0474h], ecx
loc_441414:
mov dword ptr ds:[_ZN10CGameLogic18n2PlayerPedInFocusE], 2
ret
db 090h
.text ends
end
