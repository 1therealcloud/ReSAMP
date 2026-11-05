.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_PICKUP_ADRENALINE:byte
extern _Z13FindPlayerPedi:near
extern _ZN8CPickups29GivePlayerGoodiesWithPickUpMIEti:near
extern unk_969177:byte
public _ZN6CCheat15AdrenalineCheatEv
public loc_4398a8
.text segment byte public use32 'CODE'
_ZN6CCheat15AdrenalineCheatEv:
mov dl, byte ptr ds:[unk_969177]
test dl, dl
sete al
test al, al
mov byte ptr ds:[unk_969177], al
je short loc_4398a8
xor eax, eax
mov ax, word ptr ds:[MI_PICKUP_ADRENALINE]
push 0
push eax
call near ptr _ZN8CPickups29GivePlayerGoodiesWithPickUpMIEti
add esp, 8
ret
loc_4398a8:
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 034h]
and ecx, 0FFFFFFFDh
add esp, 4
mov dword ptr [eax + 034h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
