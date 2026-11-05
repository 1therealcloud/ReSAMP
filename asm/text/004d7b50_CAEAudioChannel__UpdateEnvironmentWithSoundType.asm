.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859340:byte
extern unk_85ef9c:byte
extern unk_b60660:byte
public CAEAudioChannel__UpdateEnvironmentWithSoundType
public loc_4d7b9d
public loc_4d7bc7
.text segment byte public use32 'CODE'
CAEAudioChannel__UpdateEnvironmentWithSoundType:
mov eax, dword ptr [ecx + 8]
sub esp, 8
test eax, eax
je short loc_4d7bc7
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je short loc_4d7bc7
cmp byte ptr ds:[unk_b60660], 1
jne short loc_4d7bc7
db 08Dh,054h,024h,00h ; lea edx, [esp]
push edx
push offset unk_859340
mov dword ptr [esp + 8], 0
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx]
test eax, eax
jne short loc_4d7bc7
mov al, byte ptr [esp + 0Ch]
test al, al
mov dword ptr [esp + 4], 0FFFFD8F0h
je short loc_4d7b9d
mov dword ptr [esp + 4], 0
loc_4d7b9d:
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov ecx, dword ptr [eax]
push 4
lea edx, [esp + 8]
push edx
push 0
push 0
push 7
push offset unk_85ef9c
push eax
call dword ptr [ecx + 010h]
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
test eax, eax
je short loc_4d7bc7
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4d7bc7:
add esp, 8
ret 4
db 090h,090h,090h
.text ends
end
