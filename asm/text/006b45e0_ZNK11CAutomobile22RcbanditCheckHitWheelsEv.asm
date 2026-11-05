.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZNK11CAutomobile23RcbanditCheck1CarWheelsER8CPtrList:near
extern __ftol2:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858ca0:byte
public _ZNK11CAutomobile22RcbanditCheckHitWheelsEv
public loc_6b45fe
public loc_6b4610
public loc_6b4626
public loc_6b463c
public loc_6b463f
public loc_6b4690
public loc_6b4694
public loc_6b46d8
public loc_6b4725
public loc_6b4729
public loc_6b4771
public loc_6b4775
public loc_6b4789
public loc_6b4797
public loc_6b47a0
public loc_6b47b6
public loc_6b47dd
public loc_6b47e6
public loc_6b47f1
.text segment byte public use32 'CODE'
_ZNK11CAutomobile22RcbanditCheckHitWheelsEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 018h
push ebx
push ebp
mov ebx, ecx
mov eax, dword ptr [ebx + 014h]
push esi
xor esi, esi
cmp eax, esi
push edi
lea ecx, [eax + 030h]
jne short loc_6b45fe
lea ecx, [ebx + 4]
loc_6b45fe:
cmp eax, esi
fld dword ptr [ecx]
fsub dword ptr ds:[unk_858ca0]
lea ecx, [eax + 030h]
jne short loc_6b4610
lea ecx, [ebx + 4]
loc_6b4610:
cmp eax, esi
fld dword ptr [ecx]
fadd dword ptr ds:[unk_858ca0]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 020h]
jne short loc_6b4626
lea ecx, [ebx + 4]
loc_6b4626:
cmp eax, esi
fld dword ptr [ecx + 4]
fsub dword ptr ds:[unk_858ca0]
fstp dword ptr [esp + 018h]
je short loc_6b463c
add eax, 030h
jmp short loc_6b463f
loc_6b463c:
lea eax, [ebx + 4]
loc_6b463f:
fld dword ptr [eax + 4]
sub esp, 8
fadd dword ptr ds:[unk_858ca0]
fstp dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 024h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_6b4690
fld dword ptr [esp + 01Ch]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 014h], eax
jmp short loc_6b4694
loc_6b4690:
mov dword ptr [esp + 014h], esi
loc_6b4694:
fld dword ptr [esp + 018h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 024h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_6b46d8
fld dword ptr [esp + 01Ch]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, eax
loc_6b46d8:
fld dword ptr [esp + 020h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 024h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov edi, 077h
cmp eax, edi
jge short loc_6b4725
fld dword ptr [esp + 01Ch]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 018h], eax
jmp short loc_6b4729
loc_6b4725:
mov dword ptr [esp + 018h], edi
loc_6b4729:
fld dword ptr [esp + 024h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 024h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, edi
jge short loc_6b4771
fld dword ptr [esp + 01Ch]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 01Ch], eax
jmp short loc_6b4775
loc_6b4771:
mov dword ptr [esp + 01Ch], edi
loc_6b4775:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_6b4789
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_6b4797
loc_6b4789:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_6b4797:
cmp esi, dword ptr [esp + 01Ch]
mov ebp, esi
jg short loc_6b47e6
nop
loc_6b47a0:
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
mov ecx, edi
cmp ecx, eax
jg short loc_6b47dd
mov esi, ebp
and esi, 0Fh
shl esi, 4
loc_6b47b6:
mov eax, edi
and eax, 0Fh
add eax, esi
lea ecx, [eax + eax*2]
lea edx, [ecx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push edx
mov ecx, ebx
call near ptr _ZNK11CAutomobile23RcbanditCheck1CarWheelsER8CPtrList
test ax, ax
jne short loc_6b47f1
mov eax, dword ptr [esp + 018h]
inc edi
cmp edi, eax
jle short loc_6b47b6
loc_6b47dd:
mov eax, dword ptr [esp + 01Ch]
inc ebp
cmp ebp, eax
jle short loc_6b47a0
loc_6b47e6:
xor ax, ax
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
loc_6b47f1:
pop edi
mov ax, 1
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h
.text ends
end
