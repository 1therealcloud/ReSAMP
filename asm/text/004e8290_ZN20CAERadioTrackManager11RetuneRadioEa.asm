.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern unk_b6b976:byte
public _ZN20CAERadioTrackManager11RetuneRadioEa
public loc_4e82a4
public loc_4e82c1
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager11RetuneRadioEa:
mov al, byte ptr [esp + 4]
cmp al, 0Ch
jne short loc_4e82a4
cmp word ptr ds:[unk_b6b976], 0
ja short loc_4e82a4
mov al, 0Dh
loc_4e82a4:
mov dl, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test dl, dl
jne short loc_4e82c1
mov dl, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test dl, dl
jne short loc_4e82c1
movsx eax, al
mov dword ptr [ecx + 07Ch], eax
ret 4
loc_4e82c1:
movsx edx, al
mov dword ptr [ecx + 078h], edx
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
mov dword ptr [ecx + 05Ch], eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
