.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAERadioTrackManager21m_nAdvertIndexHistoryE:byte
extern unk_b6215c:byte
public sub_4e9760
public loc_4e9786
public loc_4e979e
.text segment byte public use32 'CODE'
sub_4e9760:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
movsx esi, byte ptr [esp + 0Ch]
lea eax, [esi + esi*4]
shl eax, 5
cmp dword ptr [eax + _ZN20CAERadioTrackManager21m_nAdvertIndexHistoryE], ebx
je short loc_4e979e
push ebp
push edi
lea edx, [eax + unk_b6215c]
mov edi, 027h
loc_4e9786:
mov ebp, dword ptr [edx - 4]
mov dword ptr [edx], ebp
add edx, -4
dec edi
jne short loc_4e9786
pop edi
mov dword ptr [eax + _ZN20CAERadioTrackManager21m_nAdvertIndexHistoryE], ebx
mov byte ptr [esi + ecx*1 + 8], 0
pop ebp
loc_4e979e:
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
