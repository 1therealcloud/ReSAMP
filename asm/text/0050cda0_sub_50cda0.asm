.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8a5b14:byte
extern unk_8a5b15:byte
extern unk_8a5b17:byte
public sub_50cda0
public loc_50cddd
.text segment byte public use32 'CODE'
sub_50cda0:
mov al, 1
mov byte ptr ds:[unk_8a5b14], al
mov byte ptr ds:[unk_8a5b15], al
mov byte ptr ds:[unk_8a5b17], al
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
je short loc_50cddd
mov eax, dword ptr [eax + 058Ch]
test eax, eax
je short loc_50cddd
mov edx, dword ptr [ecx + 0C48h]
mov dword ptr [ecx + edx*4 + 0C4Ch], eax
inc dword ptr [ecx + 0C48h]
loc_50cddd:
ret 4
.text ends
end
