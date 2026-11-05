.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi:near
extern _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i:near
extern _ZN8CClothes13RebuildPlayerEP10CPlayerPedb:near
extern aGimpleg:byte
extern unk_96915d:byte
public _ZN6CCheat20LoveConquersAllCheatEv
public loc_4394a3
.text segment byte public use32 'CODE'
_ZN6CCheat20LoveConquersAllCheatEv:
mov dl, byte ptr ds:[unk_96915d]
sub esp, 020h
test dl, dl
sete al
test al, al
mov byte ptr ds:[unk_96915d], al
je near ptr loc_4394a3
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
mov dword ptr [esp + 4], 0F9h
mov dword ptr [esp + 8], 03Fh
mov dword ptr [esp + 0Ch], 040h
mov dword ptr [esp + 010h], 04Bh
mov dword ptr [esp + 014h], 0EEh
mov dword ptr [esp + 018h], 055h
mov dword ptr [esp + 01Ch], 0CFh
mov dword ptr [esp + 020h], 0FFFFFFFEh
call near ptr _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0480h]
mov ecx, dword ptr [ecx + 4]
add esp, 8
push 011h
push offset aGimpleg
push offset aGimpleg
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0530h]
add esp, 4
cmp ecx, 032h
je short loc_4394a3
push 0
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
call near ptr _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
add esp, 8
loc_4394a3:
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
