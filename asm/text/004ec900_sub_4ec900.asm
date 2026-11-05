.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity:near
extern sub_4ec550:near
public sub_4ec900
public loc_4ec969
.text segment byte public use32 'CODE'
sub_4ec900:
sub esp, 0Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0110h]
test eax, eax
mov dword ptr [esp + 4], 0C47A0000h
mov dword ptr [esp + 8], 0C47A0000h
mov dword ptr [esp + 0Ch], 0C47A0000h
je short loc_4ec969
push esi
push 03FBh
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne short loc_4ec969
mov eax, dword ptr [esi + 0110h]
push 040200000h
push 0
push 03F800000h
push 0
push eax
lea ecx, [esp + 018h]
push ecx
push 03FBh
push 0
push 02Ch
push 028h
mov ecx, esi
call near ptr sub_4ec550
loc_4ec969:
pop esi
add esp, 0Ch
ret
db 090h,090h
.text ends
end
