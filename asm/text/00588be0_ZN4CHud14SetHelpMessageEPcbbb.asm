.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CHud__HelpMessagePermanence:byte
extern CHud__HelpMessageSound:byte
extern _?StyledText_5:byte
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN4CHud13m_HelpMessageE:byte
extern _ZN4CHud17m_LastHelpMessageE:byte
extern _ZN4CHud18m_HelpMessageStateE:byte
extern _ZN4CHud20m_HelpMessageToPrintE:byte
extern _ZN7CReplay4ModeE:byte
extern _ZN8CGarages15MessageIDStringE:byte
extern _ZN9CMessages13GxtStringCopyEPcS0_t:near
extern _ZN9CMessages16GxtStringCompareEPcS0_t:near
extern _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_:near
extern _ZN9CMessages31InsertPlayerControlKeysInStringEPc:near
extern statid:byte
extern unk_baa468:byte
extern unk_baa46c:byte
public _ZN4CHud14SetHelpMessageEPcbbb
public loc_588c85
public loc_588ca5
public loc_588ce5
public loc_588cef
public loc_588d0e
public loc_588d3a
public loc_588d3c
.text segment byte public use32 'CODE'
_ZN4CHud14SetHelpMessageEPcbbb:
mov al, byte ptr ds:[_?StyledText_5]
test al, al
jne near ptr loc_588d3c
mov al, byte ptr ds:[_ZN8CGarages15MessageIDStringE]
test al, al
jne near ptr loc_588d3c
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je near ptr loc_588d3c
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
test al, al
jne near ptr loc_588d3c
push esi
mov esi, dword ptr [esp + 8]
push edi
xor eax, eax
mov ecx, 064h
mov edi, offset _ZN4CHud20m_HelpMessageToPrintE
rep stosd
push 0190h
mov ecx, 064h
mov edi, offset _ZN4CHud17m_LastHelpMessageE
rep stosd
push esi
mov ecx, 064h
mov edi, offset _ZN4CHud13m_HelpMessageE
push offset _ZN4CHud13m_HelpMessageE
rep stosd
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
push offset _ZN4CHud13m_HelpMessageE
call near ptr _ZN9CMessages31InsertPlayerControlKeysInStringEPc
mov eax, dword ptr ds:[_ZN4CHud18m_HelpMessageStateE]
add esp, 010h
test eax, eax
je short loc_588c85
push 0190h
push offset _ZN4CHud20m_HelpMessageToPrintE
push offset _ZN4CHud13m_HelpMessageE
call near ptr _ZN9CMessages16GxtStringCompareEPcS0_t
add esp, 0Ch
test al, al
jne near ptr loc_588d3a
loc_588c85:
xor eax, eax
test esi, esi
mov ecx, 064h
mov edi, offset _ZN4CHud17m_LastHelpMessageE
rep stosd
jne short loc_588ca5
mov byte ptr ds:[_ZN4CHud13m_HelpMessageE], 0
mov byte ptr ds:[_ZN4CHud20m_HelpMessageToPrintE], 0
loc_588ca5:
push ebx
mov bl, byte ptr [esp + 018h]
test bl, bl
je short loc_588ce5
push 0190h
push offset _ZN4CHud13m_HelpMessageE
push offset _ZN4CHud20m_HelpMessageToPrintE
mov dword ptr ds:[_ZN4CHud18m_HelpMessageStateE], 1
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
push 0190h
push offset _ZN4CHud13m_HelpMessageE
push offset _ZN4CHud17m_LastHelpMessageE
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
add esp, 018h
jmp short loc_588cef
loc_588ce5:
mov dword ptr ds:[_ZN4CHud18m_HelpMessageStateE], 0
loc_588cef:
mov al, byte ptr [esp + 01Ch]
test al, al
je short loc_588d0e
push 0
push -1
push -1
push -1
push -1
push -1
push -1
push esi
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
add esp, 020h
loc_588d0e:
mov al, byte ptr [esp + 014h]
mov byte ptr ds:[CHud__HelpMessagePermanence], bl
mov byte ptr ds:[CHud__HelpMessageSound], al
mov word ptr ds:[statid], 0
mov word ptr ds:[unk_baa46c], 03E8h
mov dword ptr ds:[unk_baa468], 0
pop ebx
loc_588d3a:
pop edi
pop esi
loc_588d3c:
ret
db 090h,090h,090h
.text ends
end
