.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CRemote33TakeRemoteControlledCarFromPlayerEb:near
public _ZN11CPlayerInfo13BlowUpRCBuggyEb
public loc_56ea7c
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo13BlowUpRCBuggyEb:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0B0h]
test eax, eax
je short loc_56ea7c
mov ecx, dword ptr [eax + 01Ch]
test ch, 8
jne short loc_56ea7c
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebx
call near ptr _ZN7CRemote33TakeRemoteControlledCarFromPlayerEb
add esp, 4
test bl, bl
pop ebx
je short loc_56ea7c
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov ecx, dword ptr [esi + 0B0h]
imul eax, eax, 0190h
mov eax, dword ptr [eax + _ZN6CWorld7PlayersE]
mov edx, dword ptr [ecx]
push 0
push eax
call dword ptr [edx + 0A4h]
loc_56ea7c:
pop esi
ret 4
.text ends
end
