.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern sub_4db7c0:near
public sub_4dbdf0
public loc_4dbe2e
public loc_4dbe44
.text segment byte public use32 'CODE'
sub_4dbdf0:
push esi
push 3
mov esi, ecx
push 01Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je short loc_4dbe44
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_4dbe2e
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 2
jne short loc_4dbe2e
cmp dword ptr [eax + 0594h], 0Ah
sete dl
dec dl
and dl, 083h
add dl, 0BCh
mov byte ptr [esp + 0Ch], dl
loc_4dbe2e:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
push eax
push ecx
push edx
mov ecx, esi
call near ptr sub_4db7c0
loc_4dbe44:
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
