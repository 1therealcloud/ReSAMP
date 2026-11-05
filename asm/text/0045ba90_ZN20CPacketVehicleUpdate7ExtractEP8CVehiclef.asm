.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21ApplyPanelDamageToCarjP11CAutomobileb:near
extern _ZN11CAutomobile13SetDoorDamageE6eDoorsb:near
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN7CMatrixpLERKS_:near
extern _ZNK14CDamageManager13GetDoorStatusE6eDoors:near
extern _eh_handler_45ba90:near
extern fOne:byte
extern sub_45af40:near
extern unk_858b38:byte
extern unk_858c58:byte
extern unk_859c40:byte
extern unk_859c44:byte
extern unk_859c48:byte
public _ZN20CPacketVehicleUpdate7ExtractEP8CVehiclef
public loc_45bb97
public loc_45bc5f
public loc_45bc77
public loc_45bd9b
public loc_45bda9
public loc_45bdd9
public loc_45be09
public loc_45be39
public loc_45be69
public loc_45be99
public loc_45bec9
public loc_45bedc
public loc_45bede
public loc_45bef5
public loc_45bf4a
.text segment byte public use32 'CODE'
_ZN20CPacketVehicleUpdate7ExtractEP8CVehiclef:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_45ba90
push eax
mov dword ptr fs:[0], esp
sub esp, 0A0h
push ebp
push esi
mov esi, dword ptr [esp + 0B8h]
xor ebp, ebp
cmp esi, ebp
push edi
mov edi, ecx
je near ptr loc_45bf4a
mov dword ptr [esp + 05Ch], ebp
mov dword ptr [esp + 060h], ebp
lea eax, [esp + 01Ch]
push eax
lea ecx, [edi + 4]
mov dword ptr [esp + 0B8h], ebp
call near ptr _ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esp + 068h]
call near ptr _ZN7CMatrixC2ERKS_
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 0C0h]
push ecx
lea ecx, [esp + 068h]
mov byte ptr [esp + 0B8h], 1
fstp dword ptr [esp]
call near ptr sub_45af40
mov ecx, dword ptr [esp + 0C0h]
push ecx
lea ecx, [esp + 020h]
call near ptr sub_45af40
lea edx, [esp + 01Ch]
push edx
lea ecx, [esp + 068h]
call near ptr _ZN7CMatrixpLERKS_
mov ecx, dword ptr [esi + 014h]
lea eax, [esp + 064h]
push eax
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esi + 050h]
mov edx, ebp
mov dword ptr [ecx], edx
mov eax, ebp
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
movzx eax, byte ptr [edi + 2]
shl eax, 2
mov dword ptr [esp + 0Ch], eax
cmp dword ptr [esi + 0590h], ebp
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 014h], ebp
mov dword ptr [esp + 018h], ebp
fstp dword ptr [esi + 04C0h]
movzx ecx, byte ptr [edi + 3]
mov dword ptr [esp + 0Ch], ecx
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esi + 049Ch]
jne short loc_45bb97
mov edx, dword ptr [edi + 01Ch]
push 1
push esi
push edx
call near ptr _Z21ApplyPanelDamageToCarjP11CAutomobileb
add esp, 0Ch
loc_45bb97:
movsx eax, byte ptr [edi + 022h]
movsx ecx, byte ptr [edi + 021h]
movsx edx, byte ptr [edi + 020h]
mov dword ptr [esp + 0Ch], eax
lea eax, [esi + 044h]
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], ecx
fmul dword ptr ds:[unk_859c48]
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], edx
fmul dword ptr ds:[unk_859c48]
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859c48]
fstp dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax], ecx
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 8], ecx
movzx edx, byte ptr [edi + 02Fh]
mov eax, dword ptr [esi + 01Ch]
shl edx, 6
xor edx, eax
and edx, 080h
xor eax, edx
mov dword ptr [esi + 01Ch], eax
mov ecx, eax
movzx eax, byte ptr [edi + 02Fh]
shl eax, 01Ch
xor eax, ecx
and eax, 040000000h
xor eax, ecx
mov dword ptr [esi + 01Ch], eax
movzx ecx, byte ptr [edi + 02Fh]
movzx edx, byte ptr [edi + 02Fh]
shl ecx, 01Ch
xor ecx, eax
and ecx, 07FFFFFFFh
shl edx, 01Ch
xor ecx, edx
cmp word ptr [esi + 022h], 01B0h
mov dword ptr [esi + 01Ch], ecx
jne short loc_45bc5f
movsx eax, byte ptr [edi + 023h]
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esi + 0494h], ebp
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859c44]
fstp dword ptr [esi + 094Ch]
jmp short loc_45bc77
loc_45bc5f:
movsx ecx, byte ptr [edi + 023h]
mov dword ptr [esp + 0Ch], ecx
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b38]
fstp dword ptr [esi + 0494h]
loc_45bc77:
mov eax, dword ptr [esi + 0590h]
cmp eax, ebp
jne near ptr loc_45bec9
movsx edx, byte ptr [edi + 024h]
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b38]
fstp dword ptr [esi + 07D4h]
movsx eax, byte ptr [edi + 028h]
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859c44]
fstp dword ptr [esi + 0828h]
movsx ecx, byte ptr [edi + 025h]
mov dword ptr [esp + 0Ch], ecx
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b38]
fstp dword ptr [esi + 07D8h]
movsx edx, byte ptr [edi + 029h]
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859c44]
fstp dword ptr [esi + 082Ch]
movsx eax, byte ptr [edi + 026h]
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b38]
fstp dword ptr [esi + 07DCh]
movsx ecx, byte ptr [edi + 02Ah]
mov dword ptr [esp + 0Ch], ecx
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859c44]
fstp dword ptr [esi + 0830h]
movsx edx, byte ptr [edi + 027h]
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b38]
fstp dword ptr [esi + 07E0h]
movsx eax, byte ptr [edi + 02Bh]
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859c44]
fstp dword ptr [esi + 0834h]
movsx ecx, byte ptr [edi + 018h]
mov dword ptr [esp + 0Ch], ecx
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859c40]
fstp dword ptr [esi + 05F4h]
movsx edx, byte ptr [edi + 019h]
mov eax, dword ptr [esi + 05F4h]
mov dword ptr [esp + 0Ch], edx
mov dword ptr [esi + 05F8h], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859c40]
fstp dword ptr [esi + 060Ch]
mov ecx, dword ptr [esi + 060Ch]
mov dword ptr [esi + 0610h], ecx
mov al, byte ptr [edi + 018h]
test al, al
je short loc_45bd9b
mov byte ptr [esi + 05ABh], 1
loc_45bd9b:
mov al, byte ptr [edi + 019h]
test al, al
je short loc_45bda9
mov byte ptr [esi + 05ACh], 1
loc_45bda9:
test byte ptr [edi + 02Ch], 1
je short loc_45bdd9
lea ebp, [esi + 05A0h]
push 0
mov ecx, ebp
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
cmp eax, 4
je short loc_45bdd9
push 4
push 0
mov ecx, ebp
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 1
push 0
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
loc_45bdd9:
test byte ptr [edi + 02Ch], 2
je short loc_45be09
lea ebp, [esi + 05A0h]
push 1
mov ecx, ebp
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
cmp eax, 4
je short loc_45be09
push 4
push 1
mov ecx, ebp
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 1
push 1
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
loc_45be09:
test byte ptr [edi + 02Ch], 4
je short loc_45be39
lea ebp, [esi + 05A0h]
push 2
mov ecx, ebp
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
cmp eax, 4
je short loc_45be39
push 4
push 2
mov ecx, ebp
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 1
push 2
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
loc_45be39:
test byte ptr [edi + 02Ch], 8
je short loc_45be69
lea ebp, [esi + 05A0h]
push 3
mov ecx, ebp
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
cmp eax, 4
je short loc_45be69
push 4
push 3
mov ecx, ebp
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 1
push 3
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
loc_45be69:
test byte ptr [edi + 02Ch], 010h
je short loc_45be99
lea ebp, [esi + 05A0h]
push 4
mov ecx, ebp
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
cmp eax, 4
je short loc_45be99
push 4
push 4
mov ecx, ebp
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 1
push 4
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
loc_45be99:
test byte ptr [edi + 02Ch], 020h
je short loc_45bec9
lea ebp, [esi + 05A0h]
push 5
mov ecx, ebp
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
cmp eax, 4
je short loc_45bec9
push 4
push 5
mov ecx, ebp
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 1
push 5
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
loc_45bec9:
test byte ptr [esi + 042Dh], 2
mov al, byte ptr [esi + 0428h]
jne short loc_45bedc
or al, 010h
jmp short loc_45bede
loc_45bedc:
and al, 0EFh
loc_45bede:
mov byte ptr [esi + 0428h], al
mov eax, dword ptr [esi + 0590h]
test eax, eax
jne short loc_45bef5
mov byte ptr [esi + 0961h], 4
loc_45bef5:
mov dl, byte ptr ds:[_ZN5CGame8currAreaE]
push esi
mov byte ptr [esi + 02Fh], dl
call near ptr _ZN6CWorld6RemoveEP7CEntity
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
movzx eax, byte ptr [edi + 02Fh]
mov edi, dword ptr [esi + 040h]
shl eax, 01Dh
xor eax, edi
and eax, 020000000h
mov ecx, edi
xor ecx, eax
mov dword ptr [esi + 040h], ecx
add esp, 8
lea ecx, [esp + 064h]
mov byte ptr [esp + 0B4h], 0
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 0B4h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_45bf4a:
mov ecx, dword ptr [esp + 0ACh]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 0ACh
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
