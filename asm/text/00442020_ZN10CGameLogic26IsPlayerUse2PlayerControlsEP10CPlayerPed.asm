.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic18n2PlayerPedInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern unk_b7cf28:byte
public _ZN10CGameLogic26IsPlayerUse2PlayerControlsEP10CPlayerPed
public loc_44203f
public loc_442053
.text segment byte public use32 'CODE'
_ZN10CGameLogic26IsPlayerUse2PlayerControlsEP10CPlayerPed:
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
test eax, eax
je short loc_442053
mov eax, dword ptr ds:[unk_b7cf28]
test eax, eax
je short loc_442053
mov eax, dword ptr ds:[_ZN10CGameLogic18n2PlayerPedInFocusE]
cmp eax, 2
jne short loc_44203f
mov al, 1
ret
loc_44203f:
mov ecx, dword ptr [esp + 4]
imul eax, eax, 0190h
cmp ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
setne al
ret
loc_442053:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
