.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __ftol2:near
extern _floor:near
extern sub_563500:near
extern unk_858b34:byte
extern unk_858b38:byte
public _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb
public loc_564ad5
public loc_564ae3
public loc_564b02
public loc_564b2e
public loc_564b32
public loc_564b46
public loc_564b54
public loc_564b98
public loc_564bbb
public loc_564be1
public loc_564c07
public loc_564c31
public loc_564c4e
public loc_564c5f
.text segment byte public use32 'CODE'
_ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb:
sub esp, 018h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 02Ch]
fld dword ptr [edi]
sub esp, 8
fsub dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi + 4]
fsub dword ptr [esp + 038h]
mov esi, eax
mov dword ptr [esp + 028h], esi
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 038h]
fadd dword ptr [edi]
mov ebx, eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 038h]
fadd dword ptr [edi + 4]
mov dword ptr [esp + 034h], eax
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
mov dword ptr [esp + 024h], ebp
jae short loc_564ad5
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_564ae3
loc_564ad5:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_564ae3:
cmp ebx, ebp
mov eax, dword ptr [esp + 038h]
mov word ptr [eax], 0
mov eax, ebx
mov dword ptr [esp + 010h], eax
jg near ptr loc_564c5f
mov ebp, dword ptr [esp + 040h]
mov ebx, dword ptr [esp + 030h]
loc_564b02:
cmp esi, dword ptr [esp + 02Ch]
mov edx, esi
mov dword ptr [esp + 030h], edx
jg near ptr loc_564c4e
xor ecx, ecx
test eax, eax
setle cl
mov esi, eax
and esi, 0Fh
dec ecx
and ecx, eax
shl esi, 4
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 014h], esi
jmp short loc_564b32
loc_564b2e:
mov esi, dword ptr [esp + 014h]
loc_564b32:
xor ecx, ecx
test edx, edx
setle cl
dec ecx
and ecx, edx
cmp ecx, 077h
jl short loc_564b46
mov ecx, 077h
loc_564b46:
mov eax, dword ptr [esp + 018h]
cmp eax, 077h
jl short loc_564b54
mov eax, 077h
loc_564b54:
imul eax, eax, 078h
add eax, ecx
lea ecx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
mov eax, edx
and eax, 0Fh
add eax, esi
lea esi, [eax + eax*2]
mov al, byte ptr [esp + 044h]
test al, al
mov dword ptr [esp + 01Ch], ecx
lea esi, [esi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
je short loc_564b98
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 038h]
push ebp
push edx
mov edx, dword ptr [esp + 03Ch]
push eax
push edx
push ebx
push edi
push ecx
call near ptr sub_563500
add esp, 01Ch
loc_564b98:
mov al, byte ptr [esp + 048h]
test al, al
je short loc_564bbb
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 034h]
push ebp
push eax
push ecx
push edx
push ebx
push edi
push esi
call near ptr sub_563500
add esp, 01Ch
loc_564bbb:
mov al, byte ptr [esp + 04Ch]
test al, al
je short loc_564be1
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 034h]
push ebp
push eax
push ecx
push edx
push ebx
lea eax, [esi + 4]
push edi
push eax
call near ptr sub_563500
add esp, 01Ch
loc_564be1:
mov al, byte ptr [esp + 050h]
test al, al
je short loc_564c07
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 034h]
push ebp
push ecx
push edx
push eax
push ebx
push edi
add esi, 8
push esi
call near ptr sub_563500
add esp, 01Ch
loc_564c07:
mov al, byte ptr [esp + 054h]
test al, al
je short loc_564c31
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 034h]
push ebp
push ecx
mov ecx, dword ptr [esp + 024h]
push edx
push eax
push ebx
add ecx, 4
push edi
push ecx
call near ptr sub_563500
add esp, 01Ch
loc_564c31:
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 02Ch]
inc edx
cmp edx, eax
mov dword ptr [esp + 030h], edx
jle near ptr loc_564b2e
mov esi, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 010h]
loc_564c4e:
mov ecx, dword ptr [esp + 024h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jle near ptr loc_564b02
loc_564c5f:
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
