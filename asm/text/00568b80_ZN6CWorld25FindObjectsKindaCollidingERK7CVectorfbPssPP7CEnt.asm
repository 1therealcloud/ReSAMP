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
extern sub_565000:near
extern unk_858b34:byte
extern unk_858b38:byte
public _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb
public loc_568c35
public loc_568c43
public loc_568c62
public loc_568c8e
public loc_568c92
public loc_568ca6
public loc_568cb4
public loc_568cf8
public loc_568d1b
public loc_568d41
public loc_568d67
public loc_568d91
public loc_568dae
public loc_568dbf
.text segment byte public use32 'CODE'
_ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb:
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
jae short loc_568c35
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_568c43
loc_568c35:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_568c43:
cmp ebx, ebp
mov eax, dword ptr [esp + 038h]
mov word ptr [eax], 0
mov eax, ebx
mov dword ptr [esp + 010h], eax
jg near ptr loc_568dbf
mov ebp, dword ptr [esp + 040h]
mov ebx, dword ptr [esp + 030h]
loc_568c62:
cmp esi, dword ptr [esp + 02Ch]
mov edx, esi
mov dword ptr [esp + 030h], edx
jg near ptr loc_568dae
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
jmp short loc_568c92
loc_568c8e:
mov esi, dword ptr [esp + 014h]
loc_568c92:
xor ecx, ecx
test edx, edx
setle cl
dec ecx
and ecx, edx
cmp ecx, 077h
jl short loc_568ca6
mov ecx, 077h
loc_568ca6:
mov eax, dword ptr [esp + 018h]
cmp eax, 077h
jl short loc_568cb4
mov eax, 077h
loc_568cb4:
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
je short loc_568cf8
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
call near ptr sub_565000
add esp, 01Ch
loc_568cf8:
mov al, byte ptr [esp + 048h]
test al, al
je short loc_568d1b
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
call near ptr sub_565000
add esp, 01Ch
loc_568d1b:
mov al, byte ptr [esp + 04Ch]
test al, al
je short loc_568d41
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
call near ptr sub_565000
add esp, 01Ch
loc_568d41:
mov al, byte ptr [esp + 050h]
test al, al
je short loc_568d67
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
call near ptr sub_565000
add esp, 01Ch
loc_568d67:
mov al, byte ptr [esp + 054h]
test al, al
je short loc_568d91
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
call near ptr sub_565000
add esp, 01Ch
loc_568d91:
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 02Ch]
inc edx
cmp edx, eax
mov dword ptr [esp + 030h], edx
jle near ptr loc_568c8e
mov esi, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 010h]
loc_568dae:
mov ecx, dword ptr [esp + 024h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jle near ptr loc_568c62
loc_568dbf:
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
