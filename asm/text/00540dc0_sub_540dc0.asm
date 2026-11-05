.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad20bSniperAllowMovementE:byte
extern _ZN4CPad24bSniperAimWithRightStickE:byte
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
public sub_540dc0
public loc_540dd0
public loc_540de6
public loc_540dfd
public loc_540e0c
public loc_540e10
.text segment byte public use32 'CODE'
sub_540dc0:
cmp word ptr [ecx + 010Eh], 0
je short loc_540dd0
xor ax, ax
ret 4
loc_540dd0:
mov dl, byte ptr ds:[_ZN4CPad20bSniperAllowMovementE]
xor eax, eax
test dl, dl
jne short loc_540de6
mov dl, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test dl, dl
je short loc_540e10
loc_540de6:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_540dfd
mov edx, dword ptr [eax + 0FCh]
test edx, edx
je short loc_540dfd
xor eax, eax
ret 4
loc_540dfd:
mov al, byte ptr ds:[_ZN4CPad24bSniperAimWithRightStickE]
test al, al
je short loc_540e0c
mov ax, word ptr [ecx]
ret 4
loc_540e0c:
mov ax, word ptr [ecx + 4]
loc_540e10:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
