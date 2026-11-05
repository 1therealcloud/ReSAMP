.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN20CAERadioTrackManager23m_nDJBanterIndexHistoryE:byte
extern gRadioDJBanterBC:byte
extern unk_8c8cb4:byte
public _ZN20CAERadioTrackManager27ChooseDJBanterIndexFromListEaPA2_i
public loc_4e9640
public loc_4e9654
public loc_4e9660
public loc_4e9677
public loc_4e9690
public loc_4e969d
public loc_4e96a4
public loc_4e96ad
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager27ChooseDJBanterIndexFromListEaPA2_i:
push ebx
movsx ebx, byte ptr [esp + 8]
push ebp
push edi
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [edi + ebx*8]
or ebp, 0FFFFFFFFh
cmp eax, 0782h
je near ptr loc_4e96ad
push esi
mov esi, dword ptr [edi + ebx*8 + 4]
sub esi, eax
inc esi
lea eax, [esi - 1]
push eax
push 0
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
test esi, esi
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 014h], 0
jle short loc_4e9690
mov ebp, dword ptr [ebx*8 + unk_8c8cb4]
mov eax, dword ptr [ebx*8 + gRadioDJBanterBC]
mov edi, dword ptr [edi + ebx*8]
sub ebp, eax
dec ebp
jmp short loc_4e9640
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4e9640:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
lea eax, [ecx + edx*1]
cdq
idiv esi
mov eax, edx
add eax, edi
xor ecx, ecx
loc_4e9654:
cmp ebp, 0Fh
mov edx, 0Fh
jg short loc_4e9660
mov edx, ebp
loc_4e9660:
cmp ecx, edx
jge short loc_4e969d
mov edx, ebx
imul edx, edx, 0Fh
add edx, ecx
cmp eax, dword ptr [edx*4 + _ZN20CAERadioTrackManager23m_nDJBanterIndexHistoryE]
je short loc_4e9677
inc ecx
jmp short loc_4e9654
loc_4e9677:
mov eax, dword ptr [esp + 014h]
inc eax
cmp eax, esi
mov dword ptr [esp + 014h], eax
jl short loc_4e9640
pop esi
pop edi
pop ebp
mov eax, 0FFFFFFFFh
pop ebx
ret 8
loc_4e9690:
mov al, byte ptr [esp + 014h]
test al, al
je short loc_4e96a4
mov eax, 0FFFFFFFFh
loc_4e969d:
pop esi
pop edi
pop ebp
pop ebx
ret 8
loc_4e96a4:
pop esi
pop edi
mov eax, ebp
pop ebp
pop ebx
ret 8
loc_4e96ad:
pop edi
mov eax, ebp
pop ebp
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
