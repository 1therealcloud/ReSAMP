.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_49be70:near
extern unk_a974d0:byte
extern unk_a974d1:byte
extern unk_a974d2:byte
extern unk_a974d3:byte
public sub_49bef0
public loc_49bf30
.text segment byte public use32 'CODE'
sub_49bef0:
mov al, byte ptr [esp + 8]
test al, al
push esi
mov esi, dword ptr [esp + 8]
je short loc_49bf30
movsx eax, byte ptr [esi*4 + unk_a974d1]
movsx ecx, byte ptr [esi*4 + unk_a974d0]
push eax
push ecx
call near ptr sub_49be70
movsx edx, byte ptr [esi*4 + unk_a974d3]
movsx eax, byte ptr [esi*4 + unk_a974d2]
push edx
push eax
call near ptr sub_49be70
add esp, 010h
pop esi
ret
loc_49bf30:
movsx ecx, byte ptr [esi*4 + unk_a974d1]
movsx edx, byte ptr [esi*4 + unk_a974d0]
neg ecx
push ecx
push edx
call near ptr sub_49be70
movsx eax, byte ptr [esi*4 + unk_a974d3]
movsx ecx, byte ptr [esi*4 + unk_a974d2]
neg eax
push eax
push ecx
call near ptr sub_49be70
add esp, 010h
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
