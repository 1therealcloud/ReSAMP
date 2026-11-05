.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN23CAECutsceneTrackManager18StartTrackPlaybackEv:near
extern dummy_4D8F50:near
extern dummy_4D8F70:near
extern dummy_4D8F90:near
extern sub_4d88e0:near
extern sub_4d8f10:near
extern sub_4dbf60:near
extern unk_8ae588:byte
public _ZN23CAECutsceneTrackManager7ServiceEi
public loc_4dbfef
public loc_4dc018
public loc_4dc02d
public loc_4dc047
public loc_4dc065
public loc_4dc07a
public loc_4dc08c
public loc_4dc09a
public loc_4dc0a7
public loc_4dc0ae
public loc_4dc0b4
.text segment byte public use32 'CODE'
_ZN23CAECutsceneTrackManager7ServiceEi:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 028h]
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 028h], ecx
mov ecx, offset AEAudioHardware
mov dword ptr ds:[unk_8ae588], eax
call near ptr dummy_4D8F70
mov ecx, offset AEAudioHardware
mov dword ptr [esi + 02Ch], eax
call near ptr dummy_4D8F90
mov dword ptr [esi + 024h], eax
mov eax, dword ptr [esi + 8]
cmp eax, 7
db 0Fh,087h,0C6h,00h,00h,00h ; ja 0x4dc0ae
db 0FFh,024h,085h,0B4h,0C0h,04Dh,00h ; jmp dword ptr [eax*4 + 0x4dc0b4]
loc_4dbfef:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
xor edx, edx
mov dl, byte ptr [esi + 01Ch]
push 0
push 0
push edx
push eax
push -1
push ecx
mov ecx, offset AEAudioHardware
call near ptr sub_4d8f10
mov dword ptr [esi + 8], 1
pop esi
ret 4
loc_4dc018:
cmp dword ptr [esi + 028h], -2
jne near ptr loc_4dc0ae
mov dword ptr [esi + 8], 2
pop esi
ret 4
loc_4dc02d:
cmp byte ptr [esi], 0
je short loc_4dc0ae
mov ecx, esi
call near ptr _ZN23CAECutsceneTrackManager18StartTrackPlaybackEv
mov dword ptr [esi + 8], 3
mov byte ptr [esi], 0
pop esi
ret 4
loc_4dc047:
xor edx, edx
mov dx, word ptr [esi + 4]
push 0
mov ecx, offset AEAudioHardware
push edx
call near ptr sub_4d88e0
mov dword ptr [esi + 8], 6
pop esi
ret 4
loc_4dc065:
mov ecx, offset AEAudioHardware
call near ptr dummy_4D8F50
mov dword ptr [esi + 8], 7
pop esi
ret 4
loc_4dc07a:
mov eax, dword ptr [esi + 028h]
cmp eax, -6
je short loc_4dc0a7
cmp eax, -2
je short loc_4dc08c
cmp eax, -7
jne short loc_4dc0ae
loc_4dc08c:
mov ecx, offset AEAudioHardware
call near ptr dummy_4D8F50
pop esi
ret 4
loc_4dc09a:
mov ecx, esi
call near ptr sub_4dbf60
cmp dword ptr [esi + 028h], -6
jne short loc_4dc0ae
loc_4dc0a7:
mov dword ptr [esi + 8], 8
loc_4dc0ae:
pop esi
ret 4
db 08Bh,0FFh
loc_4dc0b4:
dd offset loc_4dbfef
db 018h,0C0h,04Dh,00h,02Dh,0C0h,04Dh,00h,09Ah,0C0h,04Dh,00h,065h,0C0h,04Dh,00h
db 047h,0C0h,04Dh,00h,065h,0C0h,04Dh,00h,07Ah,0C0h,04Dh,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
