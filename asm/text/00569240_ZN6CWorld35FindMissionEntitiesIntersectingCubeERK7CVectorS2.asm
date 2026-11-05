.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __ftol2:near
extern _floor:near
extern sub_565300:near
extern unk_858b34:byte
extern unk_858b38:byte
public _ZN6CWorld35FindMissionEntitiesIntersectingCubeERK7CVectorS2_PssPP7CEntitybbb
public loc_5692e6
public loc_5692f4
public loc_569310
public loc_569330
public loc_569334
public loc_569369
public loc_569390
public loc_5693b7
public loc_5693d0
public loc_5693e1
.text segment byte public use32 'CODE'
_ZN6CWorld35FindMissionEntitiesIntersectingCubeERK7CVectorS2_PssPP7CEntitybbb:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 020h]
fld dword ptr [edi]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi + 4]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 01Ch], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
mov ebp, dword ptr [esp + 02Ch]
fld dword ptr [ebp]
mov esi, eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [ebp + 4]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 02Ch], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
mov dword ptr [esp + 010h], eax
jae short loc_5692e6
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_5692f4
loc_5692e6:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_5692f4:
mov ebx, dword ptr [esp + 028h]
cmp esi, dword ptr [esp + 010h]
mov ecx, esi
mov word ptr [ebx], 0
mov dword ptr [esp + 028h], ecx
jg near ptr loc_5693e1
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_569310:
mov eax, dword ptr [esp + 014h]
cmp eax, dword ptr [esp + 024h]
mov edx, eax
mov dword ptr [esp + 020h], edx
jg near ptr loc_5693d0
and ecx, 0Fh
shl ecx, 4
mov dword ptr [esp + 018h], ecx
jmp short loc_569334
loc_569330:
mov ecx, dword ptr [esp + 018h]
loc_569334:
mov eax, edx
and eax, 0Fh
add eax, ecx
lea esi, [eax + eax*2]
mov al, byte ptr [esp + 034h]
test al, al
lea esi, [esi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
je short loc_569369
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 02Ch]
push 0
push 0
push 1
push eax
push ecx
push ebx
push ebp
push edi
push esi
call near ptr sub_565300
add esp, 024h
loc_569369:
mov al, byte ptr [esp + 038h]
test al, al
je short loc_569390
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 02Ch]
push 0
push 1
push 0
push edx
push eax
push ebx
push ebp
lea ecx, [esi + 4]
push edi
push ecx
call near ptr sub_565300
add esp, 024h
loc_569390:
mov al, byte ptr [esp + 03Ch]
test al, al
je short loc_5693b7
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 02Ch]
push 1
push 0
push 0
push edx
push eax
push ebx
push ebp
push edi
add esi, 8
push esi
call near ptr sub_565300
add esp, 024h
loc_5693b7:
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 024h]
inc edx
cmp edx, eax
mov dword ptr [esp + 020h], edx
jle near ptr loc_569330
mov ecx, dword ptr [esp + 028h]
loc_5693d0:
mov eax, dword ptr [esp + 010h]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 028h], ecx
jle near ptr loc_569310
loc_5693e1:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
