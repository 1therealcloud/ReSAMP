.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern mediaControl:byte
extern unk_c920d4:byte
extern unk_c920dc:byte
extern unk_c920e0:byte
extern unk_c920e4:byte
public _ReleaseVideoPlayer
public loc_746752
public loc_746767
public loc_74677c
public loc_746791
public loc_7467a6
.text segment byte public use32 'CODE'
_ReleaseVideoPlayer:
mov eax, dword ptr ds:[unk_c920dc]
push esi
xor esi, esi
cmp eax, esi
je short loc_746752
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_746752:
mov eax, dword ptr ds:[unk_c920e4]
cmp eax, esi
mov dword ptr ds:[unk_c920dc], esi
je short loc_746767
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_746767:
mov eax, dword ptr ds:[mediaControl]
cmp eax, esi
mov dword ptr ds:[unk_c920e4], esi
je short loc_74677c
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_74677c:
mov eax, dword ptr ds:[unk_c920e0]
cmp eax, esi
mov dword ptr ds:[mediaControl], esi
je short loc_746791
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_746791:
mov eax, dword ptr ds:[unk_c920d4]
cmp eax, esi
mov dword ptr ds:[unk_c920e0], esi
je short loc_7467a6
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_7467a6:
mov dword ptr ds:[unk_c920d4], esi
pop esi
ret
db 090h,090h
.text ends
end
