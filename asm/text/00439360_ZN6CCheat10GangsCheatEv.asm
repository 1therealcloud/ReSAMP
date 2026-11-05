.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi:near
extern unk_96915a:byte
public _ZN6CCheat10GangsCheatEv
public loc_4393c4
.text segment byte public use32 'CODE'
_ZN6CCheat10GangsCheatEv:
mov dl, byte ptr ds:[unk_96915a]
sub esp, 020h
test dl, dl
sete al
test al, al
mov byte ptr ds:[unk_96915a], al
je short loc_4393c4
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
mov dword ptr [esp + 4], 066h
mov dword ptr [esp + 8], 067h
mov dword ptr [esp + 0Ch], 068h
mov dword ptr [esp + 010h], 069h
mov dword ptr [esp + 014h], 06Ah
mov dword ptr [esp + 018h], 06Ch
mov dword ptr [esp + 01Ch], 06Dh
mov dword ptr [esp + 020h], 06Eh
call near ptr _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi
add esp, 4
loc_4393c4:
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
