.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi:near
extern _ZN6CCheat27EverybodyAttacksPlayerCheatEv:near
extern unk_969140:byte
extern unk_969158:byte
public _ZN6CCheat18VillagePeopleCheatEv
public loc_439e3d
.text segment byte public use32 'CODE'
_ZN6CCheat18VillagePeopleCheatEv:
mov dl, byte ptr ds:[unk_969158]
sub esp, 020h
test dl, dl
sete al
test al, al
mov byte ptr ds:[unk_969158], al
je short loc_439e3d
mov eax, 0FFFFFFFEh
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], eax
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
mov dword ptr [esp + 4], 01Bh
mov dword ptr [esp + 8], 0A1h
mov dword ptr [esp + 0Ch], 011Fh
mov dword ptr [esp + 010h], 011Ch
mov dword ptr [esp + 014h], 0F8h
call near ptr _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi
add esp, 4
call near ptr _ZN6CCheat27EverybodyAttacksPlayerCheatEv
mov byte ptr ds:[unk_969140], 1
add esp, 020h
ret
loc_439e3d:
mov byte ptr ds:[unk_969140], 0
add esp, 020h
jmp near ptr _ZN6CCheat27EverybodyAttacksPlayerCheatEv
db 090h,090h,090h,090h
.text ends
end
