.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAERadioTrackManager23m_nDJBanterIndexHistoryE:byte
extern unk_b61db0:byte
public sub_4e97b0
public loc_4e97d5
public loc_4e97ed
.text segment byte public use32 'CODE'
sub_4e97b0:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
movsx esi, byte ptr [esp + 0Ch]
mov eax, esi
imul eax, eax, 03Ch
cmp dword ptr [eax + _ZN20CAERadioTrackManager23m_nDJBanterIndexHistoryE], ebx
je short loc_4e97ed
push ebp
push edi
lea edx, [eax + unk_b61db0]
mov edi, 0Eh
loc_4e97d5:
mov ebp, dword ptr [edx - 4]
mov dword ptr [edx], ebp
add edx, -4
dec edi
jne short loc_4e97d5
pop edi
mov dword ptr [eax + _ZN20CAERadioTrackManager23m_nDJBanterIndexHistoryE], ebx
mov byte ptr [esi + ecx*1 + 8], 0
pop ebp
loc_4e97ed:
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
