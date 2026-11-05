.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CHud__HelpMessagePermanence:byte
extern CHud__HelpMessageSound:byte
extern _?StyledText_5:byte
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
extern _ZN4CHud13m_HelpMessageE:byte
extern _ZN4CHud17m_LastHelpMessageE:byte
extern _ZN4CHud18m_HelpMessageStateE:byte
extern _ZN4CHud20m_HelpMessageToPrintE:byte
extern _ZN7CReplay4ModeE:byte
extern _ZN8CGarages15MessageIDStringE:byte
extern _ZN9CMessages13GxtStringCopyEPcS0_t:near
extern _ZN9CMessages18GetGxtStringLengthEPt:near
extern _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_:near
extern _ZN9CMessages31InsertPlayerControlKeysInStringEPc:near
extern statid:byte
extern unk_baa468:byte
extern unk_baa46c:byte
public sub_588e30
public loc_588f0b
public loc_588f15
public loc_588f46
.text segment byte public use32 'CODE'
sub_588e30:
mov al, byte ptr ds:[_?StyledText_5]
sub esp, 0320h
test al, al
jne near ptr loc_588f46
mov al, byte ptr ds:[_ZN8CGarages15MessageIDStringE]
test al, al
jne near ptr loc_588f46
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je near ptr loc_588f46
mov al, byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE]
test al, al
jne near ptr loc_588f46
mov ecx, dword ptr [esp + 0328h]
mov edx, dword ptr [esp + 0324h]
push ebx
push edi
lea eax, [esp + 8]
push eax
push -1
push -1
push -1
push -1
push -1
push ecx
push edx
call near ptr _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_
lea eax, [esp + 028h]
push eax
call near ptr _ZN9CMessages18GetGxtStringLengthEPt
push 0190h
lea ecx, [esp + 030h]
push ecx
push offset _ZN4CHud13m_HelpMessageE
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
push offset _ZN4CHud13m_HelpMessageE
call near ptr _ZN9CMessages31InsertPlayerControlKeysInStringEPc
mov bl, byte ptr [esp + 036Ch]
xor eax, eax
add esp, 034h
test bl, bl
mov ecx, 064h
mov edi, offset _ZN4CHud17m_LastHelpMessageE
rep stosd
je short loc_588f0b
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
jmp short loc_588f15
loc_588f0b:
mov dword ptr ds:[_ZN4CHud18m_HelpMessageStateE], 0
loc_588f15:
mov dl, byte ptr [esp + 0334h]
pop edi
mov byte ptr ds:[CHud__HelpMessagePermanence], bl
mov byte ptr ds:[CHud__HelpMessageSound], dl
mov word ptr ds:[statid], 0
mov word ptr ds:[unk_baa46c], 03E8h
mov dword ptr ds:[unk_baa468], 0
pop ebx
loc_588f46:
add esp, 0320h
ret
db 090h,090h,090h
.text ends
end
