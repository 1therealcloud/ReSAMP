.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad20bSniperAllowMovementE:byte
extern _ZN4CPad24bSniperAimWithRightStickE:byte
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
public sub_540e20
public loc_540e30
public loc_540e46
public loc_540e5d
public loc_540e6d
public loc_540e71
.text segment byte public use32 'CODE'
sub_540e20:
cmp word ptr [ecx + 010Eh], 0
je short loc_540e30
xor ax, ax
ret 4
loc_540e30:
mov dl, byte ptr ds:[_ZN4CPad20bSniperAllowMovementE]
xor eax, eax
test dl, dl
jne short loc_540e46
mov dl, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test dl, dl
je short loc_540e71
loc_540e46:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_540e5d
mov edx, dword ptr [eax + 0FCh]
test edx, edx
je short loc_540e5d
xor eax, eax
ret 4
loc_540e5d:
mov al, byte ptr ds:[_ZN4CPad24bSniperAimWithRightStickE]
test al, al
je short loc_540e6d
mov ax, word ptr [ecx + 2]
ret 4
loc_540e6d:
mov ax, word ptr [ecx + 6]
loc_540e71:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
