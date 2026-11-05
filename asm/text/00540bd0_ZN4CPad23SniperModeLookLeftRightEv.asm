.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad20bSniperAllowMovementE:byte
extern _ZN4CPad24bSniperAimWithRightStickE:byte
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern __ftol2:near
extern fZero:byte
extern unk_85f070:byte
extern unk_863b48:byte
public _ZN4CPad23SniperModeLookLeftRightEv
public loc_540be0
public loc_540bf2
public loc_540bf9
public loc_540c39
public loc_540c51
public loc_540c62
public loc_540c9f
public loc_540cb3
.text segment byte public use32 'CODE'
_ZN4CPad23SniperModeLookLeftRightEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_540be0
xor ax, ax
ret 4
loc_540be0:
mov al, byte ptr ds:[_ZN4CPad24bSniperAimWithRightStickE]
test al, al
je short loc_540bf2
mov dx, word ptr [ecx + 4]
mov cx, word ptr [ecx]
jmp short loc_540bf9
loc_540bf2:
mov dx, word ptr [ecx]
mov cx, word ptr [ecx + 4]
loc_540bf9:
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
jne short loc_540c62
mov al, byte ptr ds:[_ZN4CPad20bSniperAllowMovementE]
test al, al
je short loc_540c39
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_540c62
push esi
mov esi, dword ptr [eax + 0FCh]
test esi, esi
pop esi
je short loc_540c62
movsx eax, cx
mov dword ptr [esp + 4], eax
movsx eax, dx
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
fabs
fild dword ptr [esp + 4]
jmp short loc_540c51
loc_540c39:
movsx eax, cx
mov dword ptr [esp + 4], eax
movsx eax, dx
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
fabs
fild dword ptr [esp + 4]
loc_540c51:
fabs
fxch st(1)
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_540c62
mov edx, ecx
loc_540c62:
movsx ecx, dx
mov dword ptr [esp + 4], ecx
fild dword ptr [esp + 4]
fld st(0)
fabs
fcomp dword ptr ds:[unk_85f070]
fnstsw ax
test ah, 041h
jne short loc_540cb3
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_540c9f
fsub dword ptr ds:[unk_85f070]
fmul dword ptr ds:[unk_863b48]
call near ptr __ftol2
ret 4
loc_540c9f:
fadd dword ptr ds:[unk_85f070]
fmul dword ptr ds:[unk_863b48]
call near ptr __ftol2
ret 4
loc_540cb3:
fstp st(0)
xor eax, eax
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
