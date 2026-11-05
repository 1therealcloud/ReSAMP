.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _?StyledText_6:byte
extern _?TimeForNextStyledText6:byte
extern _ZN4CHud12m_BigMessageE:byte
extern fZero:byte
extern unk_baa3dc:byte
extern unk_baa940:byte
extern unk_baabc0:byte
extern unk_bab1e0:byte
public _ZN4CHud13SetBigMessageEPtt
public loc_588ff6
public loc_589019
public loc_589034
public loc_589035
public loc_589052
public loc_589055
public loc_58906b
.text segment byte public use32 'CODE'
_ZN4CHud13SetBigMessageEPtt:
mov cx, word ptr [esp + 8]
push edi
movzx edi, cx
fld dword ptr [edi*4 + unk_baa3dc]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_58906b
push ebx
xor ebx, ebx
xor eax, eax
cmp cx, 5
push esi
mov esi, dword ptr [esp + 010h]
jne short loc_589034
mov edi, 5
loc_588ff6:
movzx ecx, ax
mov dl, byte ptr [ecx + esi*1]
db 03Ah,0D3h ; cmp dl, bl
je short loc_589055
cmp dl, byte ptr [ecx + unk_baabc0]
je short loc_589019
mov dword ptr ds:[_?TimeForNextStyledText6], 0
mov word ptr ds:[unk_bab1e0], bx
loc_589019:
mov dl, byte ptr [ecx + esi*1]
mov byte ptr [ecx + _?StyledText_6], dl
mov dl, byte ptr [ecx + esi*1]
inc eax
cmp ax, 080h
mov byte ptr [ecx + unk_baabc0], dl
jb short loc_588ff6
jmp short loc_589055
loc_589034:
push ebp
loc_589035:
movzx ecx, ax
mov dl, byte ptr [ecx + esi*1]
db 03Ah,0D3h ; cmp dl, bl
je short loc_589052
mov ebp, edi
shl ebp, 7
inc eax
cmp ax, 080h
mov byte ptr [ecx + ebp*1 + _ZN4CHud12m_BigMessageE], dl
jb short loc_589035
loc_589052:
mov byte ptr [esi], bl
pop ebp
loc_589055:
movzx eax, ax
shl edi, 7
add eax, edi
pop esi
mov byte ptr [eax + _ZN4CHud12m_BigMessageE], bl
mov byte ptr [eax + unk_baa940], bl
pop ebx
loc_58906b:
pop edi
ret
db 090h,090h,090h
.text ends
end
