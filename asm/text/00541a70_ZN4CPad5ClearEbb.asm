.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CKeyboardState5ClearEv:near
extern _ZN16CControllerState5ClearEv:near
extern _ZN4CPad11NewKeyStateE:byte
extern _ZN4CPad11OldKeyStateE:byte
extern _ZN4CPad12TempKeyStateE:byte
extern _ZN4CPad23NewMouseControllerStateE:byte
extern _ZN4CPad23OldMouseControllerStateE:byte
extern _ZN4CPad26PCTempMouseControllerStateE:byte
extern unk_b73405:byte
extern unk_b73406:byte
extern unk_b73407:byte
extern unk_b73408:byte
extern unk_b73409:byte
extern unk_b7340a:byte
extern unk_b73419:byte
extern unk_b7341a:byte
extern unk_b7341b:byte
extern unk_b7341c:byte
extern unk_b7341d:byte
extern unk_b7341e:byte
extern unk_b7342d:byte
extern unk_b7342e:byte
extern unk_b7342f:byte
extern unk_b73430:byte
extern unk_b73431:byte
extern unk_b73432:byte
public _ZN4CPad5ClearEbb
public loc_541b35
public loc_541b8d
.text segment byte public use32 'CODE'
_ZN4CPad5ClearEbb:
push esi
mov esi, ecx
call near ptr _ZN16CControllerState5ClearEv
lea ecx, [esi + 030h]
call near ptr _ZN16CControllerState5ClearEv
lea ecx, [esi + 078h]
call near ptr _ZN16CControllerState5ClearEv
lea ecx, [esi + 0A8h]
call near ptr _ZN16CControllerState5ClearEv
lea ecx, [esi + 0D8h]
call near ptr _ZN16CControllerState5ClearEv
mov ecx, offset _ZN4CPad11NewKeyStateE
call near ptr _ZN14CKeyboardState5ClearEv
mov ecx, offset _ZN4CPad11OldKeyStateE
call near ptr _ZN14CKeyboardState5ClearEv
mov ecx, offset _ZN4CPad12TempKeyStateE
call near ptr _ZN14CKeyboardState5ClearEv
mov cl, byte ptr [esp + 0Ch]
xor eax, eax
db 03Ah,0C8h ; cmp cl, al
mov byte ptr ds:[_ZN4CPad23NewMouseControllerStateE], al
mov byte ptr ds:[unk_b73419], al
mov byte ptr ds:[unk_b7341a], al
mov byte ptr ds:[unk_b7341b], al
mov byte ptr ds:[unk_b7341c], al
mov byte ptr ds:[unk_b7341d], al
mov byte ptr ds:[unk_b7341e], al
mov byte ptr ds:[_ZN4CPad23OldMouseControllerStateE], al
mov byte ptr ds:[unk_b7342d], al
mov byte ptr ds:[unk_b7342e], al
mov byte ptr ds:[unk_b7342f], al
mov byte ptr ds:[unk_b73430], al
mov byte ptr ds:[unk_b73431], al
mov byte ptr ds:[unk_b73432], al
mov byte ptr ds:[_ZN4CPad26PCTempMouseControllerStateE], al
mov byte ptr ds:[unk_b73405], al
mov byte ptr ds:[unk_b73406], al
mov byte ptr ds:[unk_b73407], al
mov byte ptr ds:[unk_b73408], al
mov byte ptr ds:[unk_b73409], al
mov byte ptr ds:[unk_b7340a], al
je short loc_541b35
mov byte ptr [esi + 0108h], al
loc_541b35:
xor ecx, ecx
mov byte ptr [esi + 0110h], al
mov word ptr [esi + 010Ch], ax
mov dword ptr [esi + 060h], ecx
mov dword ptr [esi + 064h], ecx
mov dword ptr [esi + 068h], ecx
mov dword ptr [esi + 06Ch], ecx
mov dword ptr [esi + 070h], ecx
cmp byte ptr [esp + 8], al
mov dword ptr [esi + 074h], eax
je short loc_541b8d
mov word ptr [esi + 010Eh], ax
mov byte ptr [esi + 0119h], al
mov byte ptr [esi + 011Ah], al
mov byte ptr [esi + 011Bh], al
mov byte ptr [esi + 011Ch], al
mov byte ptr [esi + 011Dh], al
mov byte ptr [esi + 011Eh], al
mov byte ptr [esi + 011Fh], al
loc_541b8d:
mov byte ptr [esi + 0117h], al
mov byte ptr [esi + 0118h], al
xor edx, edx
mov dword ptr [esi + 0111h], edx
mov byte ptr [esi + 0115h], dl
mov byte ptr [esi + 0116h], al
mov dword ptr [esi + 0124h], eax
mov dword ptr [esi + 0128h], eax
mov dword ptr [esi + 0120h], eax
mov dword ptr [esi + 012Ch], eax
mov byte ptr [esi + 0130h], al
pop esi
ret 8
db 090h
.text ends
end
