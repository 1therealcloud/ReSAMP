.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6962a0:near
public CTaskComplexFollowLeaderInFormation__m20
public loc_696866
public loc_69687f
public loc_696896
public loc_69689d
public loc_6968b6
public loc_6968bb
public loc_6968c9
.text segment byte public use32 'CODE'
CTaskComplexFollowLeaderInFormation__m20:
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [ecx]
mov ebx, dword ptr [eax + 0534h]
push edi
xor edi, edi
call dword ptr [edx + 010h]
cmp eax, 02C0h
jg short loc_69687f
je short loc_6968b6
sub eax, 0CAh
je short loc_696866
dec eax
je short loc_696896
sub eax, 01F1h
jne short loc_6968c9
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 024h]
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_696866:
mov eax, dword ptr [esp + 010h]
push eax
push 0CAh
mov ecx, esi
call near ptr sub_6962a0
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_69687f:
cmp eax, 02C5h
je short loc_6968b6
cmp eax, 038Bh
jne short loc_6968c9
cmp ebx, 1
je short loc_69689d
test ebx, ebx
je short loc_69689d
loc_696896:
mov edx, dword ptr [esp + 010h]
push edx
jmp short loc_6968bb
loc_69689d:
mov eax, dword ptr [esp + 010h]
push eax
push 0CBh
mov ecx, esi
call near ptr sub_6962a0
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_6968b6:
mov ecx, dword ptr [esp + 010h]
push ecx
loc_6968bb:
push 038Bh
mov ecx, esi
call near ptr sub_6962a0
mov edi, eax
loc_6968c9:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
