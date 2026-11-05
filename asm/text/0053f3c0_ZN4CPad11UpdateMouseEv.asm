.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DInput8_GetMouseState:near
extern DInput_InitMouseDevice:near
extern MousePointerStateHelper:byte
extern _IsForeground:near
extern _ZN21CMouseControllerState13CheckForInputEv:near
extern _ZN4CPad23NewMouseControllerStateE:byte
extern _ZN4CPad23OldMouseControllerStateE:byte
extern _ZN4CPad26PCTempMouseControllerStateE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _isCurrentModeFullscreen:near
extern unk_b73405:byte
extern unk_b73406:byte
extern unk_b73407:byte
extern unk_b73408:byte
extern unk_b73409:byte
extern unk_b7340a:byte
extern unk_b7340c:byte
extern unk_b73410:byte
extern unk_b73414:byte
extern unk_ba67a4:byte
extern unk_c8cfa4:byte
public _ZN4CPad11UpdateMouseEv
public loc_53f3f8
public loc_53f412
public loc_53f445
public loc_53f44c
public loc_53f4de
public loc_53f4e7
public loc_53f526
.text segment byte public use32 'CODE'
_ZN4CPad11UpdateMouseEv:
sub esp, 018h
push ebp
mov ebp, ecx
call near ptr _IsForeground
test al, al
je near ptr loc_53f526
mov eax, dword ptr ds:[unk_c8cfa4]
test eax, eax
jne short loc_53f412
mov al, byte ptr ds:[unk_ba67a4]
test al, al
mov byte ptr [esp + 4], 0
jne short loc_53f3f8
call near ptr _isCurrentModeFullscreen
test al, al
je short loc_53f3f8
mov byte ptr [esp + 4], 1
loc_53f3f8:
mov eax, dword ptr [esp + 4]
push eax
call near ptr DInput_InitMouseDevice
mov eax, dword ptr ds:[unk_c8cfa4]
add esp, 4
test eax, eax
je near ptr loc_53f526
loc_53f412:
lea ecx, [esp + 8]
push ecx
call near ptr DInput8_GetMouseState
add esp, 4
test eax, eax
jl near ptr loc_53f526
mov dl, byte ptr ds:[unk_ba67a4]
test dl, dl
mov eax, 1
mov ecx, eax
jne short loc_53f44c
mov edx, dword ptr ds:[MousePointerStateHelper]
test dh, dh
je short loc_53f445
or ecx, 0FFFFFFFFh
loc_53f445:
test dl, dl
je short loc_53f44c
or eax, 0FFFFFFFFh
loc_53f44c:
mov edx, dword ptr [esp + 8]
imul edx, eax
mov eax, dword ptr [esp + 0Ch]
imul eax, ecx
mov cl, byte ptr [esp + 014h]
mov dword ptr [esp + 4], edx
mov dl, byte ptr [esp + 015h]
and cl, 080h
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
mov al, byte ptr [esp + 016h]
and dl, 080h
fstp dword ptr ds:[unk_b73410]
and al, 080h
fild dword ptr [esp + 4]
mov byte ptr ds:[_ZN4CPad26PCTempMouseControllerStateE], cl
mov cl, byte ptr [esp + 017h]
mov byte ptr ds:[unk_b73405], dl
mov dl, byte ptr [esp + 018h]
fstp dword ptr ds:[unk_b73414]
fild dword ptr [esp + 010h]
mov byte ptr ds:[unk_b73406], al
mov eax, dword ptr [esp + 010h]
and cl, 080h
and dl, 080h
fstp dword ptr ds:[unk_b7340c]
test eax, eax
mov byte ptr ds:[unk_b73407], 0
mov byte ptr ds:[unk_b73408], 0
mov byte ptr ds:[unk_b73409], cl
mov byte ptr ds:[unk_b7340a], dl
jle short loc_53f4de
mov byte ptr ds:[unk_b73407], 1
jmp short loc_53f4e7
loc_53f4de:
jge short loc_53f4e7
mov byte ptr ds:[unk_b73408], 1
loc_53f4e7:
push esi
push edi
mov ecx, 5
mov esi, offset _ZN4CPad23NewMouseControllerStateE
mov edi, offset _ZN4CPad23OldMouseControllerStateE
rep movsd
mov ecx, 5
mov esi, offset _ZN4CPad26PCTempMouseControllerStateE
mov edi, offset _ZN4CPad23NewMouseControllerStateE
rep movsd
mov ecx, offset _ZN4CPad23NewMouseControllerStateE
call near ptr _ZN21CMouseControllerState13CheckForInputEv
test al, al
pop edi
pop esi
je short loc_53f526
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ebp + 0120h], eax
loc_53f526:
pop ebp
add esp, 018h
ret
db 090h,090h,090h,090h,090h
.text ends
end
