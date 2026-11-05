.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN6CWorld33FindNearestObjectOfTypeSectorListEiR8CPtrListRK7CVectorfbPP7CEntityPf:near
extern __ftol2:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
public _ZN6CWorld23FindNearestObjectOfTypeEiRK7CVectorfbbbbbb
public loc_5694a5
public loc_5694b3
public loc_5694e0
public loc_56950c
public loc_569510
public loc_569524
public loc_569532
public loc_569576
public loc_569599
public loc_5695bf
public loc_5695e5
public loc_56960f
public loc_56962c
public loc_569649
.text segment byte public use32 'CODE'
_ZN6CWorld23FindNearestObjectOfTypeEiRK7CVectorfbbbbbb:
sub esp, 024h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 03Ch]
fld dword ptr [edi]
sub esp, 8
fsub dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi + 4]
fsub dword ptr [esp + 048h]
mov esi, eax
mov dword ptr [esp + 034h], esi
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 048h]
fadd dword ptr [edi]
mov ebx, eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 048h]
fadd dword ptr [edi + 4]
mov dword ptr [esp + 020h], eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
mov ebp, eax
mov dword ptr [esp + 030h], ebp
jae short loc_5694a5
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_5694b3
loc_5694a5:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_5694b3:
mov eax, dword ptr [esp + 040h]
xor ecx, ecx
cmp ebx, ebp
mov dword ptr [esp + 03Ch], eax
mov eax, ebx
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 01Ch], eax
jg near ptr loc_569649
mov ebp, dword ptr [esp + 038h]
mov ebx, dword ptr [esp + 044h]
jmp short loc_5694e0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5694e0:
cmp esi, dword ptr [esp + 018h]
mov edx, esi
mov dword ptr [esp + 014h], edx
jg near ptr loc_56962c
xor ecx, ecx
test eax, eax
setle cl
mov esi, eax
and esi, 0Fh
dec ecx
and ecx, eax
shl esi, 4
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 020h], esi
jmp short loc_569510
loc_56950c:
mov esi, dword ptr [esp + 020h]
loc_569510:
xor ecx, ecx
test edx, edx
setle cl
dec ecx
and ecx, edx
cmp ecx, 077h
jl short loc_569524
mov ecx, 077h
loc_569524:
mov eax, dword ptr [esp + 024h]
cmp eax, 077h
jl short loc_569532
mov eax, 077h
loc_569532:
imul eax, eax, 078h
add eax, ecx
lea ecx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
mov eax, edx
and eax, 0Fh
add eax, esi
lea esi, [eax + eax*2]
mov al, byte ptr [esp + 048h]
test al, al
mov dword ptr [esp + 028h], ecx
lea esi, [esi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
je short loc_569576
lea edx, [esp + 03Ch]
push edx
mov edx, dword ptr [esp + 040h]
lea eax, [esp + 014h]
push eax
push ebx
push edx
push edi
push ecx
push ebp
call near ptr _ZN6CWorld33FindNearestObjectOfTypeSectorListEiR8CPtrListRK7CVectorfbPP7CEntityPf
add esp, 01Ch
loc_569576:
mov al, byte ptr [esp + 04Ch]
test al, al
je short loc_569599
mov edx, dword ptr [esp + 040h]
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 014h]
push ecx
push ebx
push edx
push edi
push esi
push ebp
call near ptr _ZN6CWorld33FindNearestObjectOfTypeSectorListEiR8CPtrListRK7CVectorfbPP7CEntityPf
add esp, 01Ch
loc_569599:
mov al, byte ptr [esp + 050h]
test al, al
je short loc_5695bf
mov edx, dword ptr [esp + 040h]
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 014h]
push ecx
push ebx
push edx
push edi
lea eax, [esi + 4]
push eax
push ebp
call near ptr _ZN6CWorld33FindNearestObjectOfTypeSectorListEiR8CPtrListRK7CVectorfbPP7CEntityPf
add esp, 01Ch
loc_5695bf:
mov al, byte ptr [esp + 054h]
test al, al
je short loc_5695e5
mov eax, dword ptr [esp + 040h]
lea ecx, [esp + 03Ch]
push ecx
lea edx, [esp + 014h]
push edx
push ebx
push eax
push edi
add esi, 8
push esi
push ebp
call near ptr _ZN6CWorld33FindNearestObjectOfTypeSectorListEiR8CPtrListRK7CVectorfbPP7CEntityPf
add esp, 01Ch
loc_5695e5:
mov al, byte ptr [esp + 058h]
test al, al
je short loc_56960f
mov eax, dword ptr [esp + 040h]
lea ecx, [esp + 03Ch]
push ecx
mov ecx, dword ptr [esp + 02Ch]
lea edx, [esp + 014h]
push edx
push ebx
push eax
push edi
add ecx, 4
push ecx
push ebp
call near ptr _ZN6CWorld33FindNearestObjectOfTypeSectorListEiR8CPtrListRK7CVectorfbPP7CEntityPf
add esp, 01Ch
loc_56960f:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
inc edx
cmp edx, eax
mov dword ptr [esp + 014h], edx
jle near ptr loc_56950c
mov esi, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 01Ch]
loc_56962c:
mov ecx, dword ptr [esp + 030h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 01Ch], eax
jle near ptr loc_5694e0
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_569649:
pop edi
pop esi
pop ebp
mov eax, ecx
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
