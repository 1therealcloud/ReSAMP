.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PcSaveHelper:byte
extern _ZN12CMenuManager17SwitchToNewScreenEa:near
extern _ZN12CMenuManager26JumpToGenericMessageScreenEaPKcS1_:near
extern _ZN12CMenuManager29DoSettingsBeforeStartingAGameEv:near
extern _ZN19CGenericGameStorage18CheckSlotDataValidEib:near
extern _ZN5CGame16bMissionPackGameE:byte
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN8C_PcSave10DeleteSlotEa:near
extern _ZN8C_PcSave16PopulateSlotInfoEv:near
extern _ZN8C_PcSave8SaveSlotEa:near
extern a4:byte
extern aFes_dee:byte
extern aFes_del:byte
extern aFes_lce:byte
extern aFes_nim:byte
extern aFet_lg:byte
extern aFet_sg:byte
extern aMpackMpackDScr:byte
extern gString:byte
extern mode:byte
extern sprintf:near
extern unk_ba8284:byte
extern unk_ba8285:byte
extern unk_ba8286:byte
public _ZN12CMenuManager18ProcessFileActionsEv
public loc_578d99
public loc_578de1
public loc_578dec
public loc_578e22
public loc_578e36
public loc_578e3d
public loc_578e4a
public loc_578e4f
public loc_578e68
public loc_578e7c
public loc_578eb8
public loc_578ed6
public loc_578eea
public loc_578f0f
public loc_578f29
public loc_578f43
.text segment byte public use32 'CODE'
_ZN12CMenuManager18ProcessFileActionsEv:
push ecx
push ebx
push esi
mov esi, ecx
movsx eax, byte ptr [esi + 015Dh]
sub eax, 0Dh
je near ptr loc_578ed6
dec eax
je near ptr loc_578e68
sub eax, 4
jne near ptr loc_578f43
mov al, byte ptr ds:[unk_ba8286]
test al, al
jne short loc_578d99
pop esi
mov byte ptr ds:[unk_ba8286], 1
pop ebx
pop ecx
ret
loc_578d99:
mov al, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
test al, al
mov bl, 1
jbe short loc_578dec
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
movzx eax, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
push eax
push offset aMpackMpackDScr
push offset gString
call near ptr sprintf
push offset mode
push offset gString
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
add esp, 014h
test eax, eax
jle short loc_578de1
push eax
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
jmp short loc_578dec
loc_578de1:
mov al, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
xor bl, bl
test al, al
jne short loc_578e3d
loc_578dec:
xor ecx, ecx
mov cl, byte ptr [esi + 015Fh]
push ecx
mov ecx, offset PcSaveHelper
call near ptr _ZN8C_PcSave8SaveSlotEa
mov ecx, offset PcSaveHelper
mov byte ptr [esp + 0Bh], al
call near ptr _ZN8C_PcSave16PopulateSlotInfoEv
mov al, byte ptr [esp + 0Bh]
test al, al
jne short loc_578e36
test bl, bl
jne short loc_578e22
mov al, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
test al, al
jne short loc_578e3d
loc_578e22:
push 013h
mov ecx, esi
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
pop esi
mov byte ptr ds:[unk_ba8286], 0
pop ebx
pop ecx
ret
loc_578e36:
mov al, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
test al, al
loc_578e3d:
jbe short loc_578e4a
test bl, bl
jne short loc_578e4a
push offset aFes_nim
jmp short loc_578e4f
loc_578e4a:
push offset a4
loc_578e4f:
push offset aFet_sg
mov ecx, esi
push 015h
call near ptr _ZN12CMenuManager26JumpToGenericMessageScreenEaPKcS1_
pop esi
mov byte ptr ds:[unk_ba8286], 0
pop ebx
pop ecx
ret
loc_578e68:
mov al, byte ptr ds:[unk_ba8285]
test al, al
jne short loc_578e7c
pop esi
mov byte ptr ds:[unk_ba8285], 1
pop ebx
pop ecx
ret
loc_578e7c:
xor edx, edx
mov dl, byte ptr [esi + 015Fh]
mov ecx, offset PcSaveHelper
push edx
call near ptr _ZN8C_PcSave10DeleteSlotEa
test al, al
je short loc_578eb8
mov ecx, offset PcSaveHelper
call near ptr _ZN8C_PcSave16PopulateSlotInfoEv
push 0Fh
mov ecx, esi
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
mov dword ptr [esi + 054h], 1
pop esi
mov byte ptr ds:[unk_ba8285], 0
pop ebx
pop ecx
ret
loc_578eb8:
push offset aFes_dee
push offset aFes_del
push 014h
mov ecx, esi
call near ptr _ZN12CMenuManager26JumpToGenericMessageScreenEaPKcS1_
pop esi
mov byte ptr ds:[unk_ba8285], 0
pop ebx
pop ecx
ret
loc_578ed6:
mov al, byte ptr ds:[unk_ba8284]
test al, al
jne short loc_578eea
pop esi
mov byte ptr ds:[unk_ba8284], 1
pop ebx
pop ecx
ret
loc_578eea:
movsx eax, byte ptr [esi + 015Fh]
push eax
call near ptr _ZN19CGenericGameStorage18CheckSlotDataValidEib
add esp, 4
test al, al
je short loc_578f29
mov al, byte ptr [esi + 0E9h]
test al, al
jne short loc_578f0f
mov ecx, esi
call near ptr _ZN12CMenuManager29DoSettingsBeforeStartingAGameEv
loc_578f0f:
mov bl, 1
mov byte ptr [esi + 032h], bl
mov byte ptr ds:[_ZN5CGame16bMissionPackGameE], 0
mov byte ptr [esi + 060h], bl
pop esi
mov byte ptr ds:[unk_ba8284], 0
pop ebx
pop ecx
ret
loc_578f29:
push offset aFes_lce
push offset aFet_lg
push 014h
mov ecx, esi
call near ptr _ZN12CMenuManager26JumpToGenericMessageScreenEaPKcS1_
mov byte ptr ds:[unk_ba8284], 0
loc_578f43:
pop esi
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
