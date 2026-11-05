.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CAEAudioHardware19GetChannelPlayTimesEsPs
public loc_4d8850
public loc_4d8865
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware19GetChannelPlayTimesEsPs:
movsx eax, word ptr [esp + 4]
movzx edx, word ptr [ecx + eax*2 + 090h]
push esi
mov esi, dword ptr [esp + 0Ch]
test esi, esi
je short loc_4d8865
lea edx, [edx + eax*1 - 1]
cmp eax, edx
jae short loc_4d8865
push ebx
sub edx, eax
push edi
lea edi, [ecx + eax*4 + 0E64h]
mov ebx, edx
jmp short loc_4d8850
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4d8850:
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx]
call dword ptr [eax + 0Ch]
mov word ptr [esi], ax
add esi, 2
add edi, 4
dec ebx
jne short loc_4d8850
pop edi
pop ebx
loc_4d8865:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
