.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13TrainHitStuffR8CPtrListP7CEntity:near
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __ftol2:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
public _Z44MarkSurroundingEntitiesForCollisionWithTrain7CVectorfP7CEntityb
public loc_6f66b8
public loc_6f66c4
public loc_6f670a
public loc_6f670c
public loc_6f6759
public loc_6f675d
public loc_6f67a5
public loc_6f67a9
public loc_6f67bd
public loc_6f67cb
public loc_6f67e0
public loc_6f67f0
public loc_6f682a
public loc_6f683b
public loc_6f6849
.text segment byte public use32 'CODE'
_Z44MarkSurroundingEntitiesForCollisionWithTrain7CVectorfP7CEntityb:
sub esp, 0Ch
fld dword ptr [esp + 010h]
push ebp
fsub dword ptr [esp + 020h]
push esi
fld dword ptr [esp + 018h]
push edi
fadd dword ptr [esp + 028h]
sub esp, 8
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 030h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 030h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_6f66b8
fld dword ptr [esp + 028h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebp, eax
mov dword ptr [esp + 01Ch], ebp
jmp short loc_6f66c4
loc_6f66b8:
mov dword ptr [esp + 01Ch], 0
mov ebp, dword ptr [esp + 01Ch]
loc_6f66c4:
fld dword ptr [esp + 010h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 030h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_6f670a
fld dword ptr [esp + 028h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov edi, eax
jmp short loc_6f670c
loc_6f670a:
xor edi, edi
loc_6f670c:
fld dword ptr [esp + 0Ch]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 030h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, 077h
cmp eax, esi
jge short loc_6f6759
fld dword ptr [esp + 028h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 028h], eax
jmp short loc_6f675d
loc_6f6759:
mov dword ptr [esp + 028h], esi
loc_6f675d:
fld dword ptr [esp + 014h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 014h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, esi
jge short loc_6f67a5
fld dword ptr [esp + 0Ch]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 0Ch], eax
jmp short loc_6f67a9
loc_6f67a5:
mov dword ptr [esp + 0Ch], esi
loc_6f67a9:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_6f67bd
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_6f67cb
loc_6f67bd:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_6f67cb:
cmp edi, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], edi
jg short loc_6f6849
push ebx
mov ebx, dword ptr [esp + 030h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6f67e0:
cmp ebp, dword ptr [esp + 02Ch]
jg short loc_6f683b
and edi, 0Fh
shl edi, 4
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6f67f0:
mov eax, ebp
and eax, 0Fh
add eax, edi
lea esi, [eax + eax*2]
lea esi, [esi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push ebx
push esi
call near ptr _Z13TrainHitStuffR8CPtrListP7CEntity
mov al, byte ptr [esp + 03Ch]
add esp, 8
test al, al
jne short loc_6f682a
lea eax, [esi + 4]
push ebx
push eax
call near ptr _Z13TrainHitStuffR8CPtrListP7CEntity
push ebx
add esi, 8
push esi
call near ptr _Z13TrainHitStuffR8CPtrListP7CEntity
add esp, 010h
loc_6f682a:
mov eax, dword ptr [esp + 02Ch]
inc ebp
cmp ebp, eax
jle short loc_6f67f0
mov edi, dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 020h]
loc_6f683b:
mov eax, dword ptr [esp + 010h]
inc edi
cmp edi, eax
mov dword ptr [esp + 014h], edi
jle short loc_6f67e0
pop ebx
loc_6f6849:
pop edi
pop esi
pop ebp
add esp, 0Ch
ret
.text ends
end
