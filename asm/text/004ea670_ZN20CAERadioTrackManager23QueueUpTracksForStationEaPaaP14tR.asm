.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN20CAERadioTrackManager16ChooseIdentIndexEa:near
extern _ZN20CAERadioTrackManager17ChooseAdvertIndexEa:near
extern _ZN20CAERadioTrackManager19ChooseDJBanterIndexEa:near
extern _ZN20CAERadioTrackManager21ChooseMusicTrackIndexEa:near
extern gRadioMusicIntros:byte
extern gRadioMusicOutros:byte
extern gRadioMusicTracks:byte
extern sub_4f3250:near
extern unk_8c9614:byte
extern unk_8ca1b4:byte
extern userTracksStuff:byte
public _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
public loc_4ea688
public loc_4ea6c9
public loc_4ea732
public loc_4ea80a
public loc_4ea84d
public loc_4ea871
public loc_4ea8ad
public loc_4ea8db
public loc_4ea900
public loc_4ea908
public loc_4ea90f
public loc_4ea918
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings:
movsx eax, byte ptr [esp + 0Ch]
cmp eax, 5
push ebx
push esi
push edi
db 0Fh,087h,08Eh,02h,00h,00h ; ja 0x4ea90f
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4ea918]
dd offset loc_4ea918
loc_4ea688:
mov ebx, dword ptr [esp + 010h]
cmp bl, 0Ch
jne short loc_4ea6c9
mov ecx, offset userTracksStuff
call near ptr sub_4f3250
mov ecx, dword ptr [esp + 014h]
movsx esi, byte ptr [ecx]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [edx + esi*4], eax
movsx eax, byte ptr [ecx]
mov byte ptr [eax + edx*1 + 02Ch], 7
movsx esi, byte ptr [ecx]
mov al, byte ptr [edx + esi*4]
mov byte ptr [esi + edx*1 + 033h], al
mov al, byte ptr [ecx]
pop edi
inc al
pop esi
mov byte ptr [ecx], al
mov al, 1
pop ebx
ret 010h
loc_4ea6c9:
push ebx
call near ptr _ZN20CAERadioTrackManager21ChooseMusicTrackIndexEa
mov esi, dword ptr [esp + 014h]
movsx ecx, byte ptr [esi]
mov edi, dword ptr [esp + 01Ch]
mov byte ptr [ecx + edi*1 + 033h], al
movsx eax, byte ptr [esi]
movsx edx, byte ptr [eax + edi*1 + 033h]
movsx ecx, bl
imul ecx, ecx, 01Fh
add edx, ecx
mov edx, dword ptr [edx*4 + gRadioMusicTracks]
mov dword ptr [edi + eax*4], edx
movsx eax, byte ptr [esi]
mov byte ptr [eax + edi*1 + 02Ch], 4
mov bl, byte ptr [esi]
inc bl
movsx edx, bl
mov byte ptr [esi], bl
lea eax, [edx + edi*1]
mov dl, byte ptr [eax + 032h]
mov byte ptr [eax + 033h], dl
movsx eax, byte ptr [esi]
movsx eax, byte ptr [eax + edi*1 + 033h]
add eax, ecx
shl eax, 3
mov ecx, dword ptr [eax + unk_8ca1b4]
mov edx, dword ptr [eax + gRadioMusicOutros]
push ecx
push edx
jmp near ptr loc_4ea84d
loc_4ea732:
mov ebx, dword ptr [esp + 010h]
cmp bl, 0Ch
je near ptr loc_4ea900
push ebp
push ebx
call near ptr _ZN20CAERadioTrackManager21ChooseMusicTrackIndexEa
mov esi, dword ptr [esp + 018h]
movsx ecx, byte ptr [esi]
mov edi, dword ptr [esp + 020h]
mov byte ptr [ecx + edi*1 + 033h], al
movsx edx, byte ptr [esi]
movsx eax, byte ptr [edx + edi*1 + 033h]
movsx ebp, bl
imul ebp, ebp, 01Fh
add eax, ebp
shl eax, 3
mov ecx, dword ptr [eax + unk_8c9614]
mov edx, dword ptr [eax + gRadioMusicIntros]
push ecx
push edx
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
movsx ecx, byte ptr [esi]
mov dword ptr [edi + ecx*4], eax
movsx edx, byte ptr [esi]
mov byte ptr [edx + edi*1 + 02Ch], 3
mov dl, byte ptr [esi]
inc dl
mov byte ptr [esi], dl
movsx eax, dl
mov cl, byte ptr [eax + edi*1 + 032h]
mov byte ptr [eax + edi*1 + 033h], cl
add eax, edi
movsx eax, byte ptr [esi]
movsx edx, byte ptr [eax + edi*1 + 033h]
add edx, ebp
mov ecx, dword ptr [edx*4 + gRadioMusicTracks]
mov dword ptr [edi + eax*4], ecx
movsx edx, byte ptr [esi]
mov byte ptr [edx + edi*1 + 02Ch], 4
mov bl, byte ptr [esi]
inc bl
mov byte ptr [esi], bl
movsx eax, bl
mov cl, byte ptr [eax + edi*1 + 032h]
add eax, edi
mov byte ptr [eax + 033h], cl
movsx edx, byte ptr [esi]
movsx eax, byte ptr [edx + edi*1 + 033h]
add eax, ebp
shl eax, 3
mov ecx, dword ptr [eax + unk_8ca1b4]
mov edx, dword ptr [eax + gRadioMusicOutros]
push ecx
push edx
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
movsx ecx, byte ptr [esi]
mov dword ptr [edi + ecx*4], eax
movsx edx, byte ptr [esi]
add esp, 010h
mov byte ptr [edx + edi*1 + 02Ch], 5
mov al, byte ptr [esi]
pop ebp
inc al
pop edi
mov byte ptr [esi], al
pop esi
mov al, 1
pop ebx
ret 010h
loc_4ea80a:
mov ebx, dword ptr [esp + 010h]
cmp bl, 0Ch
je near ptr loc_4ea900
push ebx
call near ptr _ZN20CAERadioTrackManager21ChooseMusicTrackIndexEa
mov esi, dword ptr [esp + 014h]
movsx ecx, byte ptr [esi]
mov edi, dword ptr [esp + 01Ch]
mov byte ptr [ecx + edi*1 + 033h], al
movsx edx, byte ptr [esi]
movsx eax, byte ptr [edx + edi*1 + 033h]
movsx ecx, bl
imul ecx, ecx, 01Fh
add eax, ecx
shl eax, 3
mov edx, dword ptr [eax + unk_8ca1b4]
mov eax, dword ptr [eax + gRadioMusicOutros]
push edx
push eax
loc_4ea84d:
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
movsx ecx, byte ptr [esi]
mov dword ptr [edi + ecx*4], eax
movsx edx, byte ptr [esi]
mov byte ptr [edx + edi*1 + 02Ch], 5
mov al, byte ptr [esi]
add esp, 8
inc al
pop edi
mov byte ptr [esi], al
pop esi
mov al, 1
pop ebx
ret 010h
loc_4ea871:
mov eax, dword ptr [esp + 010h]
cmp al, 0Ch
je near ptr loc_4ea900
push eax
call near ptr _ZN20CAERadioTrackManager16ChooseIdentIndexEa
mov ecx, dword ptr [esp + 014h]
movsx esi, byte ptr [ecx]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [edx + esi*4], eax
movsx eax, byte ptr [ecx]
cmp dword ptr [edx + eax*4], -1
je short loc_4ea900
mov byte ptr [eax + edx*1 + 02Ch], 0
mov al, byte ptr [ecx]
pop edi
inc al
pop esi
mov byte ptr [ecx], al
mov al, 1
pop ebx
ret 010h
loc_4ea8ad:
mov eax, dword ptr [esp + 010h]
push eax
call near ptr _ZN20CAERadioTrackManager17ChooseAdvertIndexEa
mov ecx, dword ptr [esp + 014h]
movsx esi, byte ptr [ecx]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [edx + esi*4], eax
movsx eax, byte ptr [ecx]
mov byte ptr [eax + edx*1 + 02Ch], 1
mov al, byte ptr [ecx]
pop edi
inc al
pop esi
mov byte ptr [ecx], al
mov al, 1
pop ebx
ret 010h
loc_4ea8db:
mov eax, dword ptr [esp + 010h]
cmp al, 0Ch
je short loc_4ea900
push eax
call near ptr _ZN20CAERadioTrackManager19ChooseDJBanterIndexEa
mov ecx, dword ptr [esp + 014h]
movsx esi, byte ptr [ecx]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [edx + esi*4], eax
movsx eax, byte ptr [ecx]
cmp dword ptr [edx + eax*4], -1
jne short loc_4ea908
loc_4ea900:
pop edi
pop esi
xor al, al
pop ebx
ret 010h
loc_4ea908:
mov byte ptr [eax + edx*1 + 02Ch], 2
inc byte ptr [ecx]
loc_4ea90f:
pop edi
pop esi
mov al, 1
pop ebx
ret 010h
nop
loc_4ea918:
dd offset loc_4ea871
dd offset loc_4ea8ad
dd offset loc_4ea8db
dd offset loc_4ea732
dd offset loc_4ea688
dd offset loc_4ea80a
.text ends
end
