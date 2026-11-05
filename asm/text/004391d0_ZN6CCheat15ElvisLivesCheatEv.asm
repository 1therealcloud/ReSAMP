.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi:near
extern unk_969157:byte
public _ZN6CCheat15ElvisLivesCheatEv
public loc_439225
.text segment byte public use32 'CODE'
_ZN6CCheat15ElvisLivesCheatEv:
mov dl, byte ptr ds:[unk_969157]
sub esp, 020h
test dl, dl
sete al
test al, al
mov byte ptr ds:[unk_969157], al
je short loc_439225
mov eax, 0FFFFFFFEh
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], eax
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
mov dword ptr [esp + 4], 052h
mov dword ptr [esp + 8], 053h
mov dword ptr [esp + 0Ch], 054h
call near ptr _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi
add esp, 4
loc_439225:
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
