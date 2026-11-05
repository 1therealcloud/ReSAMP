.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPlayerInfo22IsRestartingAfterDeathEv:near
extern _ZN11CPlayerInfo23IsRestartingAfterArrestEv:near
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN11CTheScripts14OnAMissionFlagE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN9CMessages22ClearSmallMessagesOnlyEv:near
public _ZN14CRunningScript18DoDeatharrestCheckEv
public loc_485aba
public loc_485ac4
public loc_485acf
public loc_485b03
public loc_485b04
.text segment byte public use32 'CODE'
_ZN14CRunningScript18DoDeatharrestCheckEv:
push esi
mov esi, ecx
mov al, byte ptr [esi + 0D3h]
test al, al
je near ptr loc_485b04
mov eax, dword ptr ds:[_ZN11CTheScripts14OnAMissionFlagE]
test eax, eax
je near ptr loc_485b04
mov ecx, dword ptr [eax + _ZN11CTheScripts11ScriptSpaceE]
push ebx
mov ebx, 1
cmp ecx, ebx
jne near ptr loc_485b03
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
add ecx, offset _ZN6CWorld7PlayersE
call near ptr _ZN11CPlayerInfo22IsRestartingAfterDeathEv
test al, al
jne short loc_485aba
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
add ecx, offset _ZN6CWorld7PlayersE
call near ptr _ZN11CPlayerInfo23IsRestartingAfterArrestEv
test al, al
je short loc_485b03
loc_485aba:
cmp word ptr [esi + 038h], bx
jbe short loc_485acf
mov ax, word ptr [esi + 038h]
loc_485ac4:
dec ax
cmp ax, bx
ja short loc_485ac4
mov word ptr [esi + 038h], ax
loc_485acf:
dec word ptr [esi + 038h]
movzx eax, word ptr [esi + 038h]
mov ecx, dword ptr [esi + eax*4 + 018h]
mov dword ptr [esi + 014h], ecx
call near ptr _ZN9CMessages22ClearSmallMessagesOnlyEv
mov edx, dword ptr ds:[_ZN11CTheScripts14OnAMissionFlagE]
mov dword ptr [edx + _ZN11CTheScripts11ScriptSpaceE], 0
mov byte ptr [esi + 0D4h], bl
mov dword ptr [esi + 0CCh], 0
loc_485b03:
pop ebx
loc_485b04:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
