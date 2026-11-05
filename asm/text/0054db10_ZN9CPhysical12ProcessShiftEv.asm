.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Scale_1:near
extern PHYSICAL_SHIFT_SPEED_DAMP:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CWorld12bSecondShiftE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CMatrix15ReorthogonaliseEv:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN9CPhysical10ApplySpeedEv:near
extern _ZN9CPhysical12RemoveAndAddEv:near
extern _ZN9CPhysical22ProcessShiftSectorListEii:near
extern _ZN9CPhysical26ProcessCollisionSectorListEii:near
extern __CIpow:near
extern __ftol2:near
extern _eh_handler_54db10:near
extern _floor:near
extern sub_4072e0:near
extern unk_858b34:byte
extern unk_858b38:byte
public _ZN9CPhysical12ProcessShiftEv
public loc_54db89
public loc_54db92
public loc_54dbcc
public loc_54dc0b
public loc_54dc97
public loc_54dca0
public loc_54dcb2
public loc_54dcbb
public loc_54dcc0
public loc_54dce1
public loc_54dcf5
public loc_54dd03
public loc_54dd94
public loc_54dda0
public loc_54ddbb
public loc_54ddc4
public loc_54dde0
public loc_54ddef
public loc_54de38
public loc_54de62
public loc_54de97
.text segment byte public use32 'CODE'
_ZN9CPhysical12ProcessShiftEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
push -1
push offset _eh_handler_54db10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 074h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi]
push edi
lea ecx, [esp + 028h]
push ecx
mov ecx, esi
call dword ptr [eax + 024h]
mov al, byte ptr [esi + 036h]
mov dl, al
xor edi, edi
and dl, 0F8h
cmp dl, 010h
mov dword ptr [esi + 0D4h], edi
je near ptr loc_54de62
test byte ptr [esi + 040h], 0E0h
jne near ptr loc_54de62
mov ecx, dword ptr [esi + 01Ch]
shr ecx, 0Ch
test cl, 1
je short loc_54dbcc
and al, 7
cmp al, 3
jne short loc_54db89
mov eax, dword ptr [esi + 0568h]
cmp eax, edi
je short loc_54db92
mov eax, dword ptr [eax + 040h]
test al, 4
je short loc_54db92
test al, 8
jne short loc_54db92
loc_54db89:
mov al, byte ptr ds:[_ZN6CWorld12bSecondShiftE]
test al, al
je short loc_54dbcc
loc_54db92:
fld dword ptr ds:[PHYSICAL_SHIFT_SPEED_DAMP]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
push ecx
fstp dword ptr [esp]
lea ecx, [esi + 044h]
call near ptr CVector__Scale_1
fld dword ptr ds:[PHYSICAL_SHIFT_SPEED_DAMP]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
push ecx
fstp dword ptr [esp]
lea ecx, [esi + 050h]
call near ptr CVector__Scale_1
loc_54dbcc:
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esp + 03Ch]
call near ptr _ZN7CMatrixC2ERKS_
mov ecx, esi
mov dword ptr [esp + 08Ch], edi
call near ptr _ZN9CPhysical10ApplySpeedEv
mov ecx, dword ptr [esi + 014h]
call near ptr _ZN7CMatrix15ReorthogonaliseEv
call near ptr sub_4072e0
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 2
mov byte ptr [esp + 013h], 0
jne short loc_54dc0b
or dword ptr [esi + 040h], 08000h
loc_54dc0b:
fld dword ptr [esp + 028h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 01Ch], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b38]
mov edi, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858b38]
mov ebx, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp edi, eax
mov dword ptr [esp + 018h], eax
mov ebp, edi
jg short loc_54dcc0
loc_54dc97:
mov edi, dword ptr [esp + 014h]
cmp edi, ebx
jg short loc_54dcbb
nop
loc_54dca0:
push ebp
push edi
mov ecx, esi
call near ptr _ZN9CPhysical22ProcessShiftSectorListEii
test al, al
je short loc_54dcb2
mov byte ptr [esp + 013h], 1
loc_54dcb2:
inc edi
cmp edi, ebx
jle short loc_54dca0
mov eax, dword ptr [esp + 018h]
loc_54dcbb:
inc ebp
cmp ebp, eax
jle short loc_54dc97
loc_54dcc0:
mov ecx, dword ptr [esi + 040h]
mov al, byte ptr [esp + 013h]
and ecx, 0FFFF7FFFh
test al, al
mov dword ptr [esi + 040h], ecx
jne short loc_54dce1
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
jne near ptr loc_54ddef
loc_54dce1:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_54dcf5
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_54dd03
loc_54dcf5:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_54dd03:
fld dword ptr [esp + 028h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
mov byte ptr [esp + 01Bh], 0
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 020h], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b38]
mov edi, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858b38]
mov ebx, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp edi, eax
mov dword ptr [esp + 014h], eax
mov ebp, edi
jg short loc_54ddef
loc_54dd94:
mov edi, dword ptr [esp + 018h]
cmp edi, ebx
jg short loc_54ddc4
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_54dda0:
push ebp
push edi
mov ecx, esi
call near ptr _ZN9CPhysical26ProcessCollisionSectorListEii
test al, al
je short loc_54ddbb
mov al, byte ptr ds:[_ZN6CWorld12bSecondShiftE]
test al, al
je short loc_54dde0
mov byte ptr [esp + 013h], 1
loc_54ddbb:
inc edi
cmp edi, ebx
jle short loc_54dda0
mov eax, dword ptr [esp + 014h]
loc_54ddc4:
inc ebp
cmp ebp, eax
jle short loc_54dd94
mov al, byte ptr [esp + 013h]
test al, al
je short loc_54ddef
mov ecx, dword ptr [esi + 014h]
lea eax, [esp + 038h]
push eax
call near ptr _ZN7CMatrixaSERKS_
jmp short loc_54de38
loc_54dde0:
mov ecx, dword ptr [esi + 014h]
lea edx, [esp + 038h]
push edx
call near ptr _ZN7CMatrixaSERKS_
jmp short loc_54de38
loc_54ddef:
mov ecx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 014h]
and ecx, 0FFFFFFEFh
or ecx, 020h
mov dword ptr [esi + 01Ch], ecx
fld dword ptr [eax + 038h]
fsub dword ptr [esp + 070h]
mov ecx, esi
fld dword ptr [eax + 034h]
fsub dword ptr [esp + 06Ch]
fld dword ptr [eax + 030h]
fsub dword ptr [esp + 068h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fsqrt
fstp dword ptr [esi + 0D4h]
call near ptr _ZN9CPhysical12RemoveAndAddEv
loc_54de38:
lea ecx, [esp + 038h]
mov dword ptr [esp + 08Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 084h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
loc_54de62:
test byte ptr [esi + 040h], 0E0h
je short loc_54de97
mov dword ptr [esp + 01Ch], 0
mov eax, dword ptr [esp + 01Ch]
lea edx, [esi + 050h]
mov dword ptr [edx], eax
mov dword ptr [esp + 020h], 0
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 0
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
loc_54de97:
mov ecx, dword ptr [esi + 01Ch]
and ecx, 0FFFFFFEFh
or ecx, 020h
mov dword ptr [esi + 01Ch], ecx
mov ecx, esi
call near ptr _ZN9CPhysical12RemoveAndAddEv
mov ecx, dword ptr [esp + 084h]
pop edi
mov dword ptr fs:[0], ecx
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
.text ends
end
