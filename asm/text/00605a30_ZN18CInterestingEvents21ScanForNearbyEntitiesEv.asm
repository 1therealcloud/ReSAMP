.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CVector15NormaliseAndMagEv:near
extern __ftol2:near
extern _floor:near
extern fZero:byte
extern g_InterestingEvents:byte
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_b6f081:byte
extern unk_b6f338:byte
extern unk_b992bc:byte
extern unk_c0b184:byte
public _ZN18CInterestingEvents21ScanForNearbyEntitiesEv
public loc_605ac5
public loc_605ac8
public loc_605b3a
public loc_605b60
public loc_605b63
public loc_605b99
public loc_605bf9
public loc_605c01
public loc_605c5f
public loc_605c61
public loc_605cc6
public loc_605cca
public loc_605d2a
public loc_605d2e
public loc_605d3e
public loc_605d47
public loc_605d61
public loc_605d80
public loc_605da0
public loc_605dd4
public loc_605dd6
public loc_605df2
public loc_605df7
public loc_605dfc
public loc_605e09
public loc_605e13
public loc_605e17
public loc_605e20
public loc_605e65
public loc_605e69
public loc_605e7a
public loc_605e8b
.text segment byte public use32 'CODE'
_ZN18CInterestingEvents21ScanForNearbyEntitiesEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 028h
test byte ptr ds:[unk_c0b184], 1
push ebx
push ebp
push esi
push edi
mov esi, ecx
je near ptr loc_605e8b
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edi, dword ptr [esi + 0134h]
mov ecx, eax
sub ecx, edi
cmp ecx, 01F4h
jb near ptr loc_605e8b
push -1
mov dword ptr [esi + 0134h], eax
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + 0130h]
mov ebx, eax
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add esp, 4
cmp ecx, eax
je near ptr loc_605b99
mov dword ptr [esi + 0130h], eax
movzx edx, byte ptr ds:[unk_b6f081]
imul edx, edx, 0238h
add edx, offset unk_b6f338
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [ebx + 014h]
test eax, eax
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 028h], edx
je short loc_605ac5
add eax, 030h
jmp short loc_605ac8
loc_605ac5:
lea eax, [ebx + 4]
loc_605ac8:
fld dword ptr [eax]
lea edi, [esi + 0148h]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 024h]
fstp dword ptr [esp + 030h]
fld dword ptr [eax + 8]
mov edx, dword ptr [esp + 030h]
fsub dword ptr [esp + 028h]
mov eax, edi
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 8], ecx
mov ecx, edi
mov dword ptr [esi + 0150h], 0
call near ptr _ZN7CVector15NormaliseAndMagEv
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_605b3a
mov edx, dword ptr [ebx + 014h]
add edx, 010h
mov ecx, dword ptr [edx]
mov eax, edi
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
loc_605b3a:
fld dword ptr [esi + 0138h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
fld st(0)
fmul dword ptr [edi]
fstp dword ptr [esp + 020h]
fld st(0)
fmul dword ptr [edi + 4]
fstp dword ptr [esp + 024h]
fmul dword ptr [edi + 8]
je short loc_605b60
add eax, 030h
jmp short loc_605b63
loc_605b60:
lea eax, [ebx + 4]
loc_605b63:
fld dword ptr [esp + 020h]
fadd dword ptr [eax]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [esp + 024h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 030h]
mov edx, dword ptr [esp + 030h]
fadd dword ptr [eax + 8]
lea eax, [esi + 013Ch]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 8], ecx
loc_605b99:
fld dword ptr [esi + 013Ch]
sub esp, 8
fsub dword ptr [esi + 0138h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_605bf9
fld dword ptr [esi + 013Ch]
sub esp, 8
fsub dword ptr [esi + 0138h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
jmp short loc_605c01
loc_605bf9:
mov dword ptr [esp + 010h], 0
loc_605c01:
fld dword ptr [esi + 0140h]
sub esp, 8
fsub dword ptr [esi + 0138h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_605c5f
fld dword ptr [esi + 0140h]
sub esp, 8
fsub dword ptr [esi + 0138h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov edi, eax
jmp short loc_605c61
loc_605c5f:
xor edi, edi
loc_605c61:
fld dword ptr [esi + 0138h]
sub esp, 8
fadd dword ptr [esi + 013Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebp, 077h
cmp eax, ebp
jge short loc_605cc6
fld dword ptr [esi + 0138h]
sub esp, 8
fadd dword ptr [esi + 013Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 014h], eax
jmp short loc_605cca
loc_605cc6:
mov dword ptr [esp + 014h], ebp
loc_605cca:
fld dword ptr [esi + 0138h]
sub esp, 8
fadd dword ptr [esi + 0140h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, ebp
jge short loc_605d2a
fld dword ptr [esi + 0138h]
sub esp, 8
fadd dword ptr [esi + 0140h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 018h], eax
jmp short loc_605d2e
loc_605d2a:
mov dword ptr [esp + 018h], ebp
loc_605d2e:
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jae short loc_605d3e
inc ax
jmp short loc_605d47
loc_605d3e:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov ax, 1
loc_605d47:
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], ax
mov word ptr [ebx + 02Ch], ax
cmp edi, dword ptr [esp + 018h]
mov ebx, edi
mov dword ptr [esp + 01Ch], ebx
jg near ptr loc_605e8b
loc_605d61:
mov ebp, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
mov edx, ebp
cmp edx, eax
jg near ptr loc_605e7a
and ebx, 0Fh
shl ebx, 4
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_605d80:
mov eax, ebp
and eax, 0Fh
add eax, ebx
lea edi, [eax + eax*2]
mov esi, dword ptr [edi*4 + unk_b992bc]
test esi, esi
lea edi, [edi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
je short loc_605e17
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_605da0:
mov eax, dword ptr [esi]
mov cx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [eax + 02Ch], cx
mov esi, dword ptr [esi + 4]
je short loc_605e13
mov word ptr [eax + 02Ch], cx
cmp dword ptr [eax + 0530h], 037h
je short loc_605e13
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_605dd4
mov edx, dword ptr [eax + 058Ch]
test edx, edx
jne short loc_605dd6
loc_605dd4:
mov edx, eax
loc_605dd6:
mov eax, dword ptr [eax + 0598h]
mov ecx, eax
sub ecx, 6
je short loc_605df7
sub ecx, 0Eh
je short loc_605df2
sub ecx, 2
jne short loc_605dfc
push edx
push 4
jmp short loc_605e09
loc_605df2:
push edx
push 6
jmp short loc_605e09
loc_605df7:
push edx
push 5
jmp short loc_605e09
loc_605dfc:
cmp eax, 7
jl short loc_605e13
cmp eax, 010h
jg short loc_605e13
push edx
push 7
loc_605e09:
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
loc_605e13:
test esi, esi
jne short loc_605da0
loc_605e17:
mov esi, dword ptr [edi]
test esi, esi
je short loc_605e69
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_605e20:
mov eax, dword ptr [esi]
mov cx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [eax + 02Ch], cx
mov esi, dword ptr [esi + 4]
je short loc_605e65
mov word ptr [eax + 02Ch], cx
test dword ptr [eax + 040h], 020000000h
jne short loc_605e65
mov ecx, dword ptr [eax + 0460h]
test ecx, ecx
je short loc_605e65
mov cl, byte ptr [eax + 03B9h]
test cl, cl
je short loc_605e65
cmp cl, 6
je short loc_605e65
push eax
push 0Eh
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
loc_605e65:
test esi, esi
jne short loc_605e20
loc_605e69:
mov eax, dword ptr [esp + 014h]
inc ebp
cmp ebp, eax
jle near ptr loc_605d80
mov ebx, dword ptr [esp + 01Ch]
loc_605e7a:
mov eax, dword ptr [esp + 018h]
inc ebx
cmp ebx, eax
mov dword ptr [esp + 01Ch], ebx
jle near ptr loc_605d61
loc_605e8b:
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
