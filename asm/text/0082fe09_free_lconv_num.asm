.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _free:near
extern unk_8e378c:byte
extern unk_8e3790:byte
extern unk_8e3794:byte
extern unk_8e37bc:byte
public ___free_lconv_num
public loc_82fe2d
public loc_82fe4a
public loc_82fe66
.text segment byte public use32 'CODE'
___free_lconv_num:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_82fe66
mov eax, dword ptr [esi]
mov ecx, dword ptr ds:[unk_8e37bc]
cmp eax, dword ptr [ecx]
je short loc_82fe2d
cmp eax, dword ptr ds:[unk_8e378c]
je short loc_82fe2d
push eax
call near ptr _free
pop ecx
loc_82fe2d:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr ds:[unk_8e37bc]
cmp eax, dword ptr [ecx + 4]
je short loc_82fe4a
cmp eax, dword ptr ds:[unk_8e3790]
je short loc_82fe4a
push eax
call near ptr _free
pop ecx
loc_82fe4a:
mov esi, dword ptr [esi + 8]
mov eax, dword ptr ds:[unk_8e37bc]
cmp esi, dword ptr [eax + 8]
je short loc_82fe66
cmp esi, dword ptr ds:[unk_8e3794]
je short loc_82fe66
push esi
call near ptr _free
pop ecx
loc_82fe66:
pop esi
ret
.text ends
end
