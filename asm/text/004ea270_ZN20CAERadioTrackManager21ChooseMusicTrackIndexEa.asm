.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN20CAERadioTrackManager19ChooseTalkRadioShowEv:near
extern _ZN20CAERadioTrackManager25m_nMusicTrackIndexHistoryE:byte
extern gRadioNumMusicTracksPerStation:byte
public _ZN20CAERadioTrackManager21ChooseMusicTrackIndexEa
public loc_4ea280
public loc_4ea286
public loc_4ea2a5
public loc_4ea2b1
public loc_4ea2c8
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager21ChooseMusicTrackIndexEa:
mov al, byte ptr [esp + 4]
cmp al, 0Bh
jne short loc_4ea280
call near ptr _ZN20CAERadioTrackManager19ChooseTalkRadioShowEv
ret 4
loc_4ea280:
push ebx
push esi
push edi
movsx esi, al
loc_4ea286:
mov eax, dword ptr [esi*4 + gRadioNumMusicTracksPerStation]
dec eax
push eax
push 0
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov ecx, dword ptr [esi*4 + gRadioNumMusicTracksPerStation]
add esp, 8
xor bl, bl
lea edi, [ecx - 2]
loc_4ea2a5:
cmp edi, 014h
mov edx, 014h
jg short loc_4ea2b1
mov edx, edi
loc_4ea2b1:
movsx ecx, bl
cmp ecx, edx
jge short loc_4ea2c8
lea edx, [esi + esi*4]
cmp al, byte ptr [ecx + edx*4 + _ZN20CAERadioTrackManager25m_nMusicTrackIndexHistoryE]
je short loc_4ea286
inc bl
jmp short loc_4ea2a5
loc_4ea2c8:
pop edi
pop esi
pop ebx
ret 4
db 090h,090h
.text ends
end
