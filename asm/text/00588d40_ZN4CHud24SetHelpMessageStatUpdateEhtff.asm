.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CHud__HelpMessagePermanence:byte
extern CHud__HelpMessageSound:byte
extern _?StyledText_5:byte
extern _Z14AsciiToGxtCharPKcPc:near
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
extern _ZN4CHud13m_HelpMessageE:byte
extern _ZN4CHud17m_LastHelpMessageE:byte
extern _ZN4CHud18m_HelpMessageStateE:byte
extern _ZN4CHud20m_HelpMessageToPrintE:byte
extern _ZN7CReplay4ModeE:byte
extern _ZN8CGarages15MessageIDStringE:byte
extern _ZN9CMessages16GxtStringCompareEPcS0_t:near
extern __ftol2:near
extern gString:byte
extern statid:byte
extern unk_baa468:byte
extern unk_baa46c:byte
public _ZN4CHud24SetHelpMessageStatUpdateEhtff
public loc_588dbf
public loc_588e28
public loc_588e29
.text segment byte public use32 'CODE'
_ZN4CHud24SetHelpMessageStatUpdateEhtff:
mov al, byte ptr ds:[_?StyledText_5]
test al, al
jne near ptr loc_588e29
mov al, byte ptr ds:[_ZN8CGarages15MessageIDStringE]
test al, al
jne near ptr loc_588e29
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je near ptr loc_588e29
mov al, byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE]
test al, al
jne near ptr loc_588e29
push edi
xor eax, eax
mov ecx, 064h
mov edi, offset _ZN4CHud20m_HelpMessageToPrintE
rep stosd
mov ecx, 064h
mov edi, offset _ZN4CHud17m_LastHelpMessageE
rep stosd
mov ecx, 064h
mov edi, offset _ZN4CHud13m_HelpMessageE
rep stosd
mov eax, dword ptr ds:[_ZN4CHud18m_HelpMessageStateE]
test eax, eax
je short loc_588dbf
push 0190h
push offset _ZN4CHud20m_HelpMessageToPrintE
push offset _ZN4CHud13m_HelpMessageE
call near ptr _ZN9CMessages16GxtStringCompareEPcS0_t
add esp, 0Ch
test al, al
jne short loc_588e28
loc_588dbf:
fld dword ptr [esp + 014h]
xor eax, eax
mov ecx, 064h
mov edi, offset _ZN4CHud17m_LastHelpMessageE
rep stosd
mov ecx, dword ptr [esp + 010h]
mov dword ptr ds:[_ZN4CHud18m_HelpMessageStateE], eax
mov byte ptr ds:[CHud__HelpMessageSound], al
mov byte ptr ds:[CHud__HelpMessagePermanence], al
mov ax, word ptr [esp + 0Ch]
mov word ptr ds:[statid], ax
mov dword ptr ds:[unk_baa468], ecx
call near ptr __ftol2
mov word ptr ds:[unk_baa46c], ax
mov al, byte ptr [esp + 8]
xor edx, edx
test al, al
sete dl
push offset _ZN4CHud13m_HelpMessageE
push offset gString
lea edx, [edx + edx*1 + 02Bh]
mov word ptr ds:[gString], dx
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 8
loc_588e28:
pop edi
loc_588e29:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
