.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cdff0:byte
extern unk_8ce012:byte
extern unk_ba8269:byte
public _ZN12CMenuManager22GetNumberOfMenuOptionsEv
public loc_573ea0
public loc_573ebd
public loc_573ec4
public loc_573ed2
public loc_573ed9
.text segment byte public use32 'CODE'
_ZN12CMenuManager22GetNumberOfMenuOptionsEv:
mov al, byte ptr [ecx + 015Dh]
cmp al, 5
je short loc_573ed9
cmp al, 2
je short loc_573ed9
push edi
movsx edi, al
cmp dword ptr ds:[unk_8cdff0], edi
je short loc_573ed2
push esi
xor al, al
mov esi, edi
xor dl, dl
imul esi, esi, 0E2h
mov byte ptr ds:[unk_ba8269], al
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_573ea0:
movzx ecx, dl
lea ecx, [ecx + ecx*8]
mov cl, byte ptr [esi + ecx*2 + unk_8ce012]
test cl, cl
je short loc_573ec4
cmp cl, 1
je short loc_573ebd
cmp cl, 014h
je short loc_573ebd
inc al
loc_573ebd:
inc dl
cmp dl, 0Ch
jb short loc_573ea0
loc_573ec4:
pop esi
mov dword ptr ds:[unk_8cdff0], edi
mov byte ptr ds:[unk_ba8269], al
pop edi
ret
loc_573ed2:
mov al, byte ptr ds:[unk_ba8269]
pop edi
ret
loc_573ed9:
mov al, 2
ret
db 090h,090h,090h,090h
.text ends
end
