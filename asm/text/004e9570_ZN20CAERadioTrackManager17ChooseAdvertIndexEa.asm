.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN20CAERadioTrackManager21m_nAdvertIndexHistoryE:byte
extern gRadioAdverts:byte
extern gnRadioStationRestrictedAdverts:byte
extern unk_8c8b8c:byte
public _ZN20CAERadioTrackManager17ChooseAdvertIndexEa
public loc_4e9582
public loc_4e95a0
public loc_4e95c0
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager17ChooseAdvertIndexEa:
push esi
movsx esi, byte ptr [esp + 8]
mov eax, esi
imul eax, eax, 05Ch
push edi
lea edi, [eax + gnRadioStationRestrictedAdverts]
loc_4e9582:
mov ecx, dword ptr ds:[unk_8c8b8c]
mov edx, dword ptr ds:[gRadioAdverts]
push ecx
push edx
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
xor ecx, ecx
mov edx, edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4e95a0:
cmp eax, dword ptr [edx]
je short loc_4e9582
inc ecx
add edx, 4
cmp ecx, 017h
jl short loc_4e95a0
lea ecx, [esi + esi*4]
shl ecx, 5
xor edx, edx
add ecx, offset _ZN20CAERadioTrackManager21m_nAdvertIndexHistoryE
jmp short loc_4e95c0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4e95c0:
cmp eax, dword ptr [ecx]
je short loc_4e9582
inc edx
add ecx, 4
cmp edx, 028h
jl short loc_4e95c0
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
