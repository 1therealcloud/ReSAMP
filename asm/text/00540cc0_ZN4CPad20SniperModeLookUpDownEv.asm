.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad15bInvertLook4PadE:byte
extern _ZN4CPad20bSniperAllowMovementE:byte
extern _ZN4CPad24bSniperAimWithRightStickE:byte
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern __ftol2:near
extern fZero:byte
extern unk_85f070:byte
extern unk_863b48:byte
public _ZN4CPad20SniperModeLookUpDownEv
public loc_540cd0
public loc_540ce3
public loc_540ceb
public loc_540d2b
public loc_540d43
public loc_540d54
public loc_540d5f
public loc_540d9c
public loc_540db0
.text segment byte public use32 'CODE'
_ZN4CPad20SniperModeLookUpDownEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_540cd0
xor ax, ax
ret 4
loc_540cd0:
mov al, byte ptr ds:[_ZN4CPad24bSniperAimWithRightStickE]
test al, al
je short loc_540ce3
mov dx, word ptr [ecx + 6]
mov cx, word ptr [ecx + 2]
jmp short loc_540ceb
loc_540ce3:
mov dx, word ptr [ecx + 2]
mov cx, word ptr [ecx + 6]
loc_540ceb:
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
jne short loc_540d54
mov al, byte ptr ds:[_ZN4CPad20bSniperAllowMovementE]
test al, al
je short loc_540d2b
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_540d54
push esi
mov esi, dword ptr [eax + 0FCh]
test esi, esi
pop esi
je short loc_540d54
movsx eax, cx
mov dword ptr [esp + 4], eax
movsx eax, dx
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
fabs
fild dword ptr [esp + 4]
jmp short loc_540d43
loc_540d2b:
movsx eax, cx
mov dword ptr [esp + 4], eax
movsx eax, dx
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
fabs
fild dword ptr [esp + 4]
loc_540d43:
fabs
fxch st(1)
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_540d54
mov edx, ecx
loc_540d54:
mov al, byte ptr ds:[_ZN4CPad15bInvertLook4PadE]
test al, al
je short loc_540d5f
neg edx
loc_540d5f:
movsx ecx, dx
mov dword ptr [esp + 4], ecx
fild dword ptr [esp + 4]
fld st(0)
fabs
fcomp dword ptr ds:[unk_85f070]
fnstsw ax
test ah, 041h
jne short loc_540db0
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_540d9c
fsub dword ptr ds:[unk_85f070]
fmul dword ptr ds:[unk_863b48]
call near ptr __ftol2
ret 4
loc_540d9c:
fadd dword ptr ds:[unk_85f070]
fmul dword ptr ds:[unk_863b48]
call near ptr __ftol2
ret 4
loc_540db0:
fstp st(0)
xor eax, eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
