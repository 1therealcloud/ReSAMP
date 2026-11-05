.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN14CEntityScanner5ClearEv:near
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __ftol2:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b48:byte
public _ZN14CEntityScanner22ScanForEntitiesInRangeEiRK4CPed
public loc_5ffa34
public loc_5ffa42
public loc_5ffa90
public loc_5ffa9a
public loc_5ffaaa
public loc_5ffab3
public loc_5ffb1b
public loc_5ffb23
public loc_5ffb77
public loc_5ffb79
public loc_5ffbd2
public loc_5ffbda
public loc_5ffc31
public loc_5ffc39
public loc_5ffc49
public loc_5ffc52
public loc_5ffc70
public loc_5ffc90
public loc_5ffcb6
public loc_5ffcbb
public loc_5ffcbd
public loc_5ffcd0
public loc_5ffd02
public loc_5ffd0e
public loc_5ffd11
public loc_5ffd53
public loc_5ffd74
public loc_5ffd76
public loc_5ffd86
public loc_5ffd9b
public loc_5ffdac
public loc_5ffdb7
public loc_5ffdc3
public loc_5ffdc9
public loc_5ffddd
public loc_5ffde5
public loc_5ffdfb
public loc_5ffe14
public loc_5ffe21
public loc_5ffe36
.text segment byte public use32 'CODE'
_ZN14CEntityScanner22ScanForEntitiesInRangeEiRK4CPed:
sub esp, 064h
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 4]
push edi
xor edi, edi
xor cl, cl
cmp eax, edi
jne short loc_5ffa34
mov cl, 1
loc_5ffa34:
mov edx, dword ptr [ebx + 8]
inc eax
cmp eax, edx
mov dword ptr [ebx + 4], eax
jle short loc_5ffa42
mov dword ptr [ebx + 4], edi
loc_5ffa42:
test cl, cl
je near ptr loc_5ffddd
push ebp
push esi
mov ecx, ebx
call near ptr _ZN14CEntityScanner5ClearEv
push -1
call near ptr _Z13FindPlayerPedi
mov ebp, dword ptr [esp + 080h]
mov ecx, dword ptr [ebp + 047Ch]
fld dword ptr [ecx + 0BCh]
add esp, 4
fcomp dword ptr [ecx + 0C0h]
cmp eax, ebp
sete byte ptr [esp + 07Ch]
fnstsw ax
test ah, 041h
jne short loc_5ffa90
mov eax, dword ptr [ecx + 0BCh]
mov dword ptr [esp + 010h], eax
jmp short loc_5ffa9a
loc_5ffa90:
mov ecx, dword ptr [ecx + 0C0h]
mov dword ptr [esp + 010h], ecx
loc_5ffa9a:
mov eax, dword ptr [ebp + 014h]
cmp eax, edi
je short loc_5ffaaa
lea esi, [eax + 030h]
mov dword ptr [esp + 018h], esi
jmp short loc_5ffab3
loc_5ffaaa:
lea edx, [ebp + 4]
mov dword ptr [esp + 018h], edx
mov esi, edx
loc_5ffab3:
fld dword ptr [esi]
mov dword ptr [esp + 014h], edi
fsub dword ptr [esp + 010h]
mov eax, 07F7FFFFFh
sub esp, 8
mov ecx, 010h
fmul dword ptr ds:[unk_858b38]
lea edi, [esp + 03Ch]
rep stosd
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_5ffb1b
fld dword ptr [esi]
sub esp, 8
fsub dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 024h], eax
jmp short loc_5ffb23
loc_5ffb1b:
mov dword ptr [esp + 024h], 0
loc_5ffb23:
fld dword ptr [esi + 4]
sub esp, 8
fsub dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_5ffb77
fld dword ptr [esi + 4]
sub esp, 8
fsub dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, eax
jmp short loc_5ffb79
loc_5ffb77:
xor esi, esi
loc_5ffb79:
fld dword ptr [esp + 010h]
mov edi, dword ptr [esp + 018h]
fadd dword ptr [edi]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 077h
jge short loc_5ffbd2
fld dword ptr [esp + 010h]
sub esp, 8
fadd dword ptr [edi]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 01Ch], eax
jmp short loc_5ffbda
loc_5ffbd2:
mov dword ptr [esp + 01Ch], 077h
loc_5ffbda:
fld dword ptr [esp + 010h]
sub esp, 8
fadd dword ptr [edi + 4]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 077h
jge short loc_5ffc31
fld dword ptr [esp + 010h]
sub esp, 8
fadd dword ptr [edi + 4]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 020h], eax
jmp short loc_5ffc39
loc_5ffc31:
mov dword ptr [esp + 020h], 077h
loc_5ffc39:
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jae short loc_5ffc49
inc ax
jmp short loc_5ffc52
loc_5ffc49:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov ax, 1
loc_5ffc52:
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], ax
mov word ptr [ebp + 02Ch], ax
cmp esi, dword ptr [esp + 020h]
mov ecx, esi
mov dword ptr [esp + 02Ch], ecx
jg near ptr loc_5ffdac
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5ffc70:
mov eax, dword ptr [esp + 024h]
cmp eax, dword ptr [esp + 01Ch]
mov edi, eax
mov dword ptr [esp + 028h], edi
jg near ptr loc_5ffd9b
mov esi, ecx
and esi, 0Fh
shl esi, 4
mov dword ptr [esp + 030h], esi
loc_5ffc90:
mov eax, edi
and eax, 0Fh
add eax, esi
lea edx, [eax + eax*2]
mov eax, dword ptr [esp + 078h]
xor ecx, ecx
sub eax, ecx
lea edx, [edx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
je short loc_5ffcbb
dec eax
je short loc_5ffcb6
dec eax
jne short loc_5ffcbd
lea ecx, [edx + 8]
jmp short loc_5ffcbd
loc_5ffcb6:
lea ecx, [edx + 4]
jmp short loc_5ffcbd
loc_5ffcbb:
mov ecx, edx
loc_5ffcbd:
mov ebp, dword ptr [ecx]
test ebp, ebp
je near ptr loc_5ffd86
jmp short loc_5ffcd0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5ffcd0:
mov edi, dword ptr [ebp]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [edi + 02Ch], ax
mov ebp, dword ptr [ebp + 4]
je near ptr loc_5ffd76
mov word ptr [edi + 02Ch], ax
cmp dword ptr [esp + 078h], 1
jne short loc_5ffd02
mov al, byte ptr [esp + 07Ch]
test al, al
jne short loc_5ffd02
cmp dword ptr [edi + 0530h], 037h
je short loc_5ffd76
loc_5ffd02:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5ffd0e
add eax, 030h
jmp short loc_5ffd11
loc_5ffd0e:
lea eax, [edi + 4]
loc_5ffd11:
mov ecx, dword ptr [esp + 018h]
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_5ffd74
xor esi, esi
lea ecx, [ebx + 0Ch]
loc_5ffd53:
cmp dword ptr [ecx], 0
je near ptr loc_5ffde5
fcom dword ptr [esp + esi*4 + 034h]
fnstsw ax
test ah, 5
jnp near ptr loc_5ffdfb
inc esi
add ecx, 4
cmp esi, 010h
jl short loc_5ffd53
loc_5ffd74:
fstp st(0)
loc_5ffd76:
test ebp, ebp
jne near ptr loc_5ffcd0
mov edi, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 030h]
loc_5ffd86:
mov eax, dword ptr [esp + 01Ch]
inc edi
cmp edi, eax
mov dword ptr [esp + 028h], edi
jle near ptr loc_5ffc90
mov ecx, dword ptr [esp + 02Ch]
loc_5ffd9b:
mov eax, dword ptr [esp + 020h]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 02Ch], ecx
jle near ptr loc_5ffc70
loc_5ffdac:
mov edi, dword ptr [esp + 014h]
test edi, edi
jle short loc_5ffdc9
lea esi, [ebx + 0Ch]
loc_5ffdb7:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5ffdc3
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_5ffdc3:
add esi, 4
dec edi
jne short loc_5ffdb7
loc_5ffdc9:
mov ecx, dword ptr [ebx + 0Ch]
test ecx, ecx
pop esi
pop ebp
je short loc_5ffddd
lea eax, [ebx + 04Ch]
push eax
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_5ffddd:
pop edi
pop ebx
add esp, 064h
ret 8
loc_5ffde5:
mov eax, dword ptr [esp + 014h]
fstp dword ptr [esp + esi*4 + 034h]
inc eax
mov dword ptr [ebx + esi*4 + 0Ch], edi
mov dword ptr [esp + 014h], eax
jmp near ptr loc_5ffd76
loc_5ffdfb:
fild dword ptr [esp + 014h]
fcom dword ptr ds:[unk_858b48]
fnstsw ax
test ah, 5
jnp short loc_5ffe14
fstp st(0)
fld dword ptr ds:[unk_858b48]
loc_5ffe14:
call near ptr __ftol2
cmp eax, esi
jle short loc_5ffe36
lea ecx, [ebx + eax*4 + 0Ch]
loc_5ffe21:
mov edx, dword ptr [ecx - 4]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + eax*4 + 030h]
mov dword ptr [esp + eax*4 + 034h], edx
dec eax
sub ecx, 4
cmp eax, esi
jg short loc_5ffe21
loc_5ffe36:
mov eax, dword ptr [esp + 014h]
fstp dword ptr [esp + esi*4 + 034h]
cmp eax, 010h
mov dword ptr [ebx + esi*4 + 0Ch], edi
jge near ptr loc_5ffd76
inc eax
mov dword ptr [esp + 014h], eax
jmp near ptr loc_5ffd76
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
