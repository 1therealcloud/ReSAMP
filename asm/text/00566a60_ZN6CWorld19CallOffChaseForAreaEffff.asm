.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN6CWorld33CallOffChaseForAreaSectorListPedsER8CPtrListffffffff:near
extern __ftol2:near
extern _floor:near
extern sub_563a80:near
extern unk_85862c:byte
extern unk_858b34:byte
extern unk_858b38:byte
public _ZN6CWorld19CallOffChaseForAreaEffff
public loc_566b3e
public loc_566b4c
public loc_566b63
public loc_566b79
public loc_566b80
public loc_566bf8
public loc_566c06
.text segment byte public use32 'CODE'
_ZN6CWorld19CallOffChaseForAreaEffff:
sub esp, 020h
fld dword ptr [esp + 024h]
push ebx
fsub dword ptr ds:[unk_85862c]
push esi
push edi
sub esp, 8
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 040h]
fadd dword ptr ds:[unk_85862c]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 03Ch]
fsub dword ptr ds:[unk_85862c]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 044h]
fadd dword ptr ds:[unk_85862c]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b38]
mov esi, eax
mov dword ptr [esp + 030h], esi
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b38]
mov ebx, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 024h], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
mov edi, eax
mov dword ptr [esp + 024h], edi
jae short loc_566b3e
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_566b4c
loc_566b3e:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_566b4c:
cmp ebx, edi
mov ecx, ebx
mov dword ptr [esp + 020h], ecx
jg near ptr loc_566c06
mov ebx, dword ptr [esp + 03Ch]
push ebp
mov ebp, dword ptr [esp + 03Ch]
loc_566b63:
cmp esi, dword ptr [esp + 020h]
jg near ptr loc_566bf8
and ecx, 0Fh
shl ecx, 4
mov dword ptr [esp + 040h], ecx
jmp short loc_566b80
loc_566b79:
mov ecx, dword ptr [esp + 040h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_566b80:
mov edx, dword ptr [esp + 018h]
mov eax, esi
and eax, 0Fh
add eax, ecx
mov ecx, dword ptr [esp + 014h]
lea edi, [eax + eax*2]
mov eax, dword ptr [esp + 010h]
push eax
mov eax, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 040h]
push edx
mov edx, dword ptr [esp + 040h]
push eax
push ebx
push ebp
push ecx
push edx
lea edi, [edi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push edi
call near ptr sub_563a80
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 03Ch]
push eax
mov eax, dword ptr [esp + 044h]
push ecx
mov ecx, dword ptr [esp + 064h]
push edx
mov edx, dword ptr [esp + 064h]
push eax
push ebx
push ebp
push ecx
push edx
add edi, 4
push edi
call near ptr _ZN6CWorld33CallOffChaseForAreaSectorListPedsER8CPtrListffffffff
mov eax, dword ptr [esp + 068h]
add esp, 048h
inc esi
cmp esi, eax
jle short loc_566b79
mov edi, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 024h]
loc_566bf8:
inc ecx
cmp ecx, edi
mov dword ptr [esp + 024h], ecx
jle near ptr loc_566b63
pop ebp
loc_566c06:
pop edi
pop esi
pop ebx
add esp, 020h
ret
db 090h,090h,090h
.text ends
end
