.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_836c58:near
extern unk_b5ebc8:byte
extern unk_b5f208:byte
extern unk_b5f858:byte
public sub_4d5db0
public loc_4d5dc8
public loc_4d5df2
.text segment byte public use32 'CODE'
sub_4d5db0:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[unk_b5f858]
shl esi, 5
lea esi, [esi + unk_b5f208]
mov edx, esi
sub edx, eax
loc_4d5dc8:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_4d5dc8
push esi
call near ptr sub_836c58
mov esi, dword ptr ds:[unk_b5f858]
mov eax, dword ptr [esp + 010h]
shl esi, 5
lea esi, [esi + unk_b5ebc8]
mov edx, esi
add esp, 4
sub edx, eax
loc_4d5df2:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_4d5df2
push esi
call near ptr sub_836c58
mov eax, dword ptr ds:[unk_b5f858]
add esp, 4
inc eax
mov dword ptr ds:[unk_b5f858], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
