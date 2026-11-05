.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12IsStatCappedEt:near
extern _ZN6CStats14StatTypesFloatE:byte
extern _ZN6CStats20CheckForStatsMessageEb:near
extern _ZN6CStats22UpdateStatsAddToHealthEj:near
extern _ZN6CStats31ProcessReactionStatsOnIncrementEh:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern __ftol2:near
extern fZero:byte
extern unk_858b8c:byte
extern unk_858c4c:byte
extern unk_863204:byte
extern unk_b78e20:byte
extern unk_b7cedc:byte
extern unk_b7cee7:byte
public _ZN6CStats13IncrementStatEtf
public loc_55c1dc
public loc_55c1f5
public loc_55c263
public loc_55c283
public loc_55c2bb
public loc_55c2d8
public loc_55c328
public loc_55c32a
public loc_55c366
public loc_55c3dd
public loc_55c3f1
public loc_55c3f3
public loc_55c407
.text segment byte public use32 'CODE'
_ZN6CStats13IncrementStatEtf:
push ecx
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_55c407
push ebx
mov ebx, dword ptr [esp + 0Ch]
cmp bx, 052h
jae short loc_55c1f5
fld dword ptr [esp + 010h]
movzx ecx, bx
push ebx
fadd dword ptr [ecx*4 + _ZN6CStats14StatTypesFloatE]
fst dword ptr [ecx*4 + _ZN6CStats14StatTypesFloatE]
call near ptr _ZN6CStats12IsStatCappedEt
add esp, 4
test al, al
je near ptr loc_55c3dd
fcom dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 5
jnp short loc_55c1dc
fstp st(0)
fld dword ptr ds:[unk_858c4c]
loc_55c1dc:
push ebx
fstp dword ptr [ecx*4 + _ZN6CStats14StatTypesFloatE]
call near ptr _ZN6CStats31ProcessReactionStatsOnIncrementEh
add esp, 4
pop ebx
add esp, 4
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55c1f5:
push esi
movzx esi, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push edi
imul esi, esi, 0190h
movzx edi, bx
mov eax, edi
sub eax, 0F5h
je near ptr loc_55c366
sub eax, 05Ah
je short loc_55c283
fld dword ptr [esp + 018h]
call near ptr __ftol2
mov ecx, dword ptr [edi*4 + unk_b78e20]
movsx eax, ax
add ecx, eax
push ebx
mov dword ptr [edi*4 + unk_b78e20], ecx
mov dword ptr [esp + 01Ch], ecx
call near ptr _ZN6CStats12IsStatCappedEt
add esp, 4
test al, al
je near ptr loc_55c3f3
fild dword ptr [esp + 018h]
fcom dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 5
jnp short loc_55c263
fstp st(0)
fld dword ptr ds:[unk_858c4c]
loc_55c263:
call near ptr __ftol2
mov dword ptr [edi*4 + unk_b78e20], eax
pop edi
pop esi
push ebx
call near ptr _ZN6CStats31ProcessReactionStatsOnIncrementEh
add esp, 4
pop ebx
add esp, 4
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55c283:
movsx edx, word ptr [esi + unk_b7cedc]
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b8c]
fsubp st(1), st(0)
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_55c2bb
fld dword ptr ds:[fZero]
jmp short loc_55c2d8
loc_55c2bb:
fld dword ptr [esp + 0Ch]
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[unk_863204]
fnstsw ax
test ah, 5
jnp short loc_55c2d8
fstp st(0)
fld dword ptr ds:[unk_863204]
loc_55c2d8:
call near ptr __ftol2
mov word ptr [esi + unk_b7cedc], ax
movzx eax, byte ptr [esi + unk_b7cee7]
mov ecx, dword ptr [esi + _ZN6CWorld7PlayersE]
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fsub dword ptr [ecx + 0540h]
call near ptr __ftol2
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fld dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 1
jne short loc_55c328
fstp dword ptr [esp + 018h]
mov word ptr [esi + unk_b7cedc], 0
jmp short loc_55c32a
loc_55c328:
fstp st(0)
loc_55c32a:
mov esi, dword ptr [esi + _ZN6CWorld7PlayersE]
fld dword ptr [esp + 018h]
fadd dword ptr [esi + 0540h]
fstp dword ptr [esi + 0540h]
fld dword ptr [esp + 018h]
call near ptr __ftol2
push eax
call near ptr _ZN6CStats22UpdateStatsAddToHealthEj
add esp, 4
pop edi
pop esi
push ebx
call near ptr _ZN6CStats31ProcessReactionStatsOnIncrementEh
add esp, 4
pop ebx
add esp, 4
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55c366:
movzx edx, byte ptr [esi + unk_b7cee7]
mov eax, dword ptr [esi + _ZN6CWorld7PlayersE]
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
fsub dword ptr [eax + 0540h]
call near ptr __ftol2
mov ecx, dword ptr [esp + 018h]
push ecx
push 014Fh
mov dword ptr [esp + 014h], eax
call near ptr _ZN6CStats13IncrementStatEtf
fild dword ptr [esp + 014h]
fld dword ptr [esp + 020h]
add esp, 8
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_55c3f1
fld dword ptr [esp + 018h]
push ecx
fsub st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
push 015h
fstp st(0)
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
pop edi
pop esi
push ebx
call near ptr _ZN6CStats31ProcessReactionStatsOnIncrementEh
add esp, 4
pop ebx
add esp, 4
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55c3dd:
push ebx
fstp st(0)
call near ptr _ZN6CStats31ProcessReactionStatsOnIncrementEh
add esp, 4
pop ebx
add esp, 4
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55c3f1:
fstp st(0)
loc_55c3f3:
pop edi
pop esi
push ebx
call near ptr _ZN6CStats31ProcessReactionStatsOnIncrementEh
add esp, 4
pop ebx
add esp, 4
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55c407:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
