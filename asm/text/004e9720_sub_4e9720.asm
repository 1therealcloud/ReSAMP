.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAERadioTrackManager20m_nIdentIndexHistoryE:byte
extern unk_b6299c:byte
public sub_4e9720
public loc_4e9743
public loc_4e9755
.text segment byte public use32 'CODE'
sub_4e9720:
movsx ecx, byte ptr [esp + 4]
shl ecx, 5
mov eax, dword ptr [ecx + _ZN20CAERadioTrackManager20m_nIdentIndexHistoryE]
push esi
mov esi, dword ptr [esp + 0Ch]
cmp eax, esi
je short loc_4e9755
lea eax, [ecx + unk_b6299c]
mov edx, 7
push edi
loc_4e9743:
mov edi, dword ptr [eax - 4]
mov dword ptr [eax], edi
add eax, -4
dec edx
jne short loc_4e9743
mov dword ptr [ecx + _ZN20CAERadioTrackManager20m_nIdentIndexHistoryE], esi
pop edi
loc_4e9755:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
