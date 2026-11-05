.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAERadioTrackManager25m_nMusicTrackIndexHistoryE:byte
extern unk_b62b3f:byte
public _ZN20CAERadioTrackManager27AddMusicTrackIndexToHistoryEaa
public loc_4e96f0
public loc_4e970f
public loc_4e9710
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager27AddMusicTrackIndexToHistoryEaa:
push edi
mov edi, ecx
mov cl, byte ptr [esp + 0Ch]
test cl, cl
jl short loc_4e9710
push esi
movsx esi, byte ptr [esp + 0Ch]
lea eax, [esi + esi*4]
cmp byte ptr [eax*4 + _ZN20CAERadioTrackManager25m_nMusicTrackIndexHistoryE], cl
je short loc_4e970f
mov eax, 013h
lea edx, [esi + esi*4]
push ebx
jmp short loc_4e96f0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_4e96f0:
mov bl, byte ptr [eax + edx*4 + unk_b62b3f]
mov byte ptr [eax + edx*4 + _ZN20CAERadioTrackManager25m_nMusicTrackIndexHistoryE], bl
dec eax
test eax, eax
jg short loc_4e96f0
mov byte ptr [edx*4 + _ZN20CAERadioTrackManager25m_nMusicTrackIndexHistoryE], cl
inc byte ptr [esi + edi*1 + 8]
pop ebx
loc_4e970f:
pop esi
loc_4e9710:
pop edi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
