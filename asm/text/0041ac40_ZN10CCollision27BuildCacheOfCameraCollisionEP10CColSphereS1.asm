.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z15FindPlayerSpeedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN10CCollision29CheckCameraCollisionBuildingsEiiP7CColBoxP10CColSphereS3_S3_:near
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern __ftol2:near
extern _floor:near
extern sub_415230:near
extern sub_41a990:near
extern sub_41ab20:near
extern sub_63a690:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_8a5b14:byte
extern unk_8a5b15:byte
extern unk_8a5b16:byte
extern unk_965590:byte
extern unk_965594:byte
extern unk_965598:byte
extern unk_96559c:byte
extern unk_9655d8:byte
extern unk_9655e4:byte
public _ZN10CCollision27BuildCacheOfCameraCollisionEP10CColSphereS1_
public loc_41ad31
public loc_41ad35
public loc_41ad79
public loc_41adc6
public loc_41adca
public loc_41ae12
public loc_41ae16
public loc_41ae4d
public loc_41ae5b
public loc_41aecd
public loc_41aed9
public loc_41af17
public loc_41af21
public loc_41af30
public loc_41af5e
public loc_41af65
public loc_41af91
public loc_41afb8
public loc_41afc5
public loc_41afe8
.text segment byte public use32 'CODE'
_ZN10CCollision27BuildCacheOfCameraCollisionEP10CColSphereS1_:
sub esp, 060h
push ebx
mov ebx, dword ptr [esp + 068h]
push ebp
mov ebp, dword ptr [esp + 070h]
push esi
push edi
push ebp
lea eax, [esp + 058h]
push ebx
push eax
call near ptr sub_415230
fld dword ptr [esp + 06Ch]
fsub dword ptr [esp + 060h]
add esp, 0Ch
fld dword ptr [esp + 064h]
push 0FFh
fsub dword ptr [esp + 05Ch]
xor edi, edi
fld dword ptr [esp + 06Ch]
push edi
fsub dword ptr [esp + 064h]
push edi
fld st(2)
lea ecx, [esp + 034h]
fmul dword ptr ds:[unk_858b8c]
push ecx
fld st(2)
push ecx
fmul dword ptr ds:[unk_858b8c]
lea ecx, [esp + 054h]
fld st(2)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 050h]
fxch st(1)
fadd dword ptr [esp + 068h]
fstp dword ptr [esp + 03Ch]
fadd dword ptr [esp + 06Ch]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 050h]
fadd dword ptr [esp + 070h]
fstp dword ptr [esp + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
fld dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858b38]
sub esp, 8
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 024h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_41ad31
fld dword ptr [esp + 01Ch]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 01Ch], eax
jmp short loc_41ad35
loc_41ad31:
mov dword ptr [esp + 01Ch], edi
loc_41ad35:
fld dword ptr [esp + 058h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_41ad79
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov edi, eax
loc_41ad79:
fld dword ptr [esp + 060h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, 077h
cmp eax, esi
jge short loc_41adc6
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 014h], eax
jmp short loc_41adca
loc_41adc6:
mov dword ptr [esp + 014h], esi
loc_41adca:
fld dword ptr [esp + 064h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, esi
jge short loc_41ae12
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 018h], eax
jmp short loc_41ae16
loc_41ae12:
mov dword ptr [esp + 018h], esi
loc_41ae16:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov dword ptr ds:[unk_96559c], edx
mov dword ptr ds:[unk_965598], edi
mov dword ptr ds:[unk_965594], eax
mov dword ptr ds:[unk_965590], ecx
jae short loc_41ae4d
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_41ae5b
loc_41ae4d:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_41ae5b:
mov al, byte ptr ds:[unk_8a5b14]
mov dl, byte ptr ds:[unk_8a5b16]
mov cl, byte ptr ds:[unk_8a5b15]
mov byte ptr [esp + 012h], al
mov eax, dword ptr ds:[_ZN6CWorld13pIgnoreEntityE]
test eax, eax
mov dword ptr ds:[unk_9655d8], 0
mov byte ptr [esp + 010h], 0
mov byte ptr [esp + 011h], dl
mov byte ptr [esp + 013h], cl
mov dword ptr [esp + 024h], eax
jne short loc_41aed9
push eax
call near ptr _Z13FindPlayerPedi
mov esi, eax
mov eax, dword ptr [esi + 047Ch]
add esp, 4
push 02BDh
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_41aecd
mov esi, dword ptr [esi + 047Ch]
push 02BCh
lea ecx, [esi + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_41aed9
loc_41aecd:
mov ecx, eax
call near ptr sub_63a690
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], eax
loc_41aed9:
push 0
push 0
mov dword ptr [esp + 028h], 0
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_41af17
push 0
call near ptr _Z15FindPlayerSpeedi
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 038h], edx
mov edx, dword ptr [eax + 8]
lea eax, [esp + 038h]
add esp, 4
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 03Ch], edx
mov dword ptr [esp + 020h], eax
loc_41af17:
cmp edi, dword ptr [esp + 018h]
jg near ptr loc_41afe8
loc_41af21:
mov esi, dword ptr [esp + 01Ch]
cmp esi, dword ptr [esp + 014h]
jg near ptr loc_41afc5
nop
loc_41af30:
mov al, byte ptr [esp + 011h]
test al, al
je short loc_41af65
push ebp
push ebx
lea ecx, [esp + 048h]
push ecx
lea edx, [esp + 060h]
push edx
push edi
push esi
mov byte ptr ds:[unk_9655e4], 1
call near ptr _ZN10CCollision29CheckCameraCollisionBuildingsEiiP7CColBoxP10CColSphereS3_S3_
add esp, 018h
test al, al
je short loc_41af5e
mov byte ptr [esp + 010h], 1
loc_41af5e:
mov byte ptr ds:[unk_9655e4], 0
loc_41af65:
mov al, byte ptr [esp + 012h]
test al, al
je short loc_41af91
mov eax, dword ptr [esp + 020h]
push eax
push ebp
push ebx
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 064h]
push edx
push edi
push esi
call near ptr sub_41a990
add esp, 01Ch
test al, al
je short loc_41af91
mov byte ptr [esp + 010h], 1
loc_41af91:
mov al, byte ptr [esp + 013h]
test al, al
je short loc_41afb8
push ebp
push ebx
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 060h]
push ecx
push edi
push esi
call near ptr sub_41ab20
add esp, 018h
test al, al
je short loc_41afb8
mov byte ptr [esp + 010h], 1
loc_41afb8:
mov eax, dword ptr [esp + 014h]
inc esi
cmp esi, eax
jle near ptr loc_41af30
loc_41afc5:
mov eax, dword ptr [esp + 018h]
inc edi
cmp edi, eax
jle near ptr loc_41af21
mov edx, dword ptr [esp + 024h]
mov al, byte ptr [esp + 010h]
pop edi
pop esi
pop ebp
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], edx
pop ebx
add esp, 060h
ret
loc_41afe8:
mov eax, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], eax
mov al, byte ptr [esp + 4]
pop ebx
add esp, 060h
ret
db 090h,090h,090h
.text ends
end
