.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer23GetCyclesPerMillisecondEv:near
extern __ftol2:near
extern fOne:byte
extern unk_858b40:byte
extern unk_858c48:byte
extern unk_858c54:byte
extern unk_863ad4:byte
extern unk_863ad8:byte
public _ZN12CLoadMonitor8EndFrameEv
public loc_53d0ee
public loc_53d0fd
public loc_53d143
public loc_53d14e
public loc_53d166
public loc_53d175
public loc_53d187
public loc_53d19e
public loc_53d1b0
public loc_53d1c7
public loc_53d1d9
public loc_53d207
public loc_53d216
public loc_53d230
public loc_53d241
public loc_53d283
public loc_53d290
public loc_53d2c0
public loc_53d2eb
public loc_53d306
public loc_53d320
public loc_53d33a
public loc_53d354
public loc_53d36e
public loc_53d388
public loc_53d3a3
public loc_53d3bd
public loc_53d3d2
public loc_53d3d8
public loc_53d3dc
public loc_53d3e6
public loc_53d3ef
public loc_53d406
public loc_53d40a
public loc_53d425
public loc_53d441
public loc_53d457
public loc_53d46a
public loc_53d477
.text segment byte public use32 'CODE'
_ZN12CLoadMonitor8EndFrameEv:
sub esp, 010h
push ebx
push esi
push edi
push -1
mov esi, ecx
call near ptr _Z13FindPlayerPedi
xor ebx, ebx
add esp, 4
cmp eax, ebx
je short loc_53d143
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_53d0ee
mov ecx, dword ptr [eax + 058Ch]
cmp ecx, ebx
je short loc_53d0ee
add ecx, 044h
mov eax, dword ptr [ecx]
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + 8]
jmp short loc_53d0fd
loc_53d0ee:
add eax, 044h
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
loc_53d0fd:
fld dword ptr [esp + 010h]
mov dword ptr [esp + 014h], edx
fmul dword ptr ds:[unk_858b40]
mov dword ptr [esp + 018h], eax
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b40]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b40]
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
call near ptr __ftol2
mov dword ptr [esi + 048h], eax
loc_53d143:
mov eax, dword ptr [esi + 03Ch]
cmp eax, dword ptr [esi + 04Ch]
jbe short loc_53d14e
mov dword ptr [esi + 04Ch], eax
loc_53d14e:
test eax, eax
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
lea edi, [esi + 08Ch]
jge short loc_53d166
fadd dword ptr ds:[unk_858c54]
loc_53d166:
fadd dword ptr [edi]
mov eax, dword ptr [esi + 040h]
cmp eax, dword ptr [esi + 050h]
fstp dword ptr [edi]
jbe short loc_53d175
mov dword ptr [esi + 050h], eax
loc_53d175:
test eax, eax
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
jge short loc_53d187
fadd dword ptr ds:[unk_858c54]
loc_53d187:
fadd dword ptr [esi + 090h]
mov eax, dword ptr [esi + 044h]
cmp eax, dword ptr [esi + 054h]
fstp dword ptr [esi + 090h]
jbe short loc_53d19e
mov dword ptr [esi + 054h], eax
loc_53d19e:
test eax, eax
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
jge short loc_53d1b0
fadd dword ptr ds:[unk_858c54]
loc_53d1b0:
fadd dword ptr [esi + 094h]
mov eax, dword ptr [esi + 048h]
cmp eax, dword ptr [esi + 058h]
fstp dword ptr [esi + 094h]
jbe short loc_53d1c7
mov dword ptr [esi + 058h], eax
loc_53d1c7:
test eax, eax
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
jge short loc_53d1d9
fadd dword ptr ds:[unk_858c54]
loc_53d1d9:
fadd dword ptr [esi + 098h]
fstp dword ptr [esi + 098h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, dword ptr [esi + 020h]
cmp eax, 07D0h
jbe short loc_53d207
mov dword ptr [esi + 024h], ebx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
pop edi
mov dword ptr [esi + 020h], ecx
pop esi
pop ebx
add esp, 010h
ret
loc_53d207:
cmp eax, 03E8h
jae short loc_53d216
inc dword ptr [esi + 024h]
jmp near ptr loc_53d46a
loc_53d216:
mov eax, dword ptr [esi + 024h]
cmp eax, ebx
mov dword ptr [esi + 028h], eax
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 020h], edx
jne short loc_53d230
mov dword ptr [esi + 024h], 1
loc_53d230:
mov eax, dword ptr [esi + 024h]
fild dword ptr [esi + 024h]
test eax, eax
push ebp
jge short loc_53d241
fadd dword ptr ds:[unk_858c54]
loc_53d241:
fdivr dword ptr ds:[fOne]
mov ebp, 4
fld st(0)
fmul dword ptr [edi]
fstp dword ptr [edi]
fld st(0)
fmul dword ptr [esi + 090h]
fstp dword ptr [esi + 090h]
fld st(0)
fmul dword ptr [esi + 094h]
fstp dword ptr [esi + 094h]
fmul dword ptr [esi + 098h]
fstp dword ptr [esi + 098h]
mov dword ptr [esi + 024h], ebx
lea ebx, [esi + 09Ch]
loc_53d283:
lea eax, [ebx + 01Ch]
mov ecx, 7
jmp short loc_53d290
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_53d290:
mov edx, dword ptr [eax - 4]
mov dword ptr [eax], edx
add eax, -4
dec ecx
jne short loc_53d290
fld dword ptr [edi]
call near ptr __ftol2
mov dword ptr [ebx], eax
mov dword ptr [edi], 0
add edi, 4
add ebx, 020h
dec ebp
jne short loc_53d283
xor ebx, ebx
mov dword ptr [esi + 014h], ebx
xor edi, edi
mov ebp, 2
nop
loc_53d2c0:
mov ecx, dword ptr [esi + edi*4 + 04Ch]
cmp ecx, ebx
je near ptr loc_53d3d8
lea eax, [edi*8]
mov edx, dword ptr [esi + eax*4 + 09Ch]
fild dword ptr [esi + eax*4 + 09Ch]
test edx, edx
jge short loc_53d2eb
fadd dword ptr ds:[unk_858c54]
loc_53d2eb:
lea edx, [edi + 5]
shl edx, 5
mov edx, dword ptr [edx + esi*1]
test edx, edx
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
jge short loc_53d306
fadd dword ptr ds:[unk_858c54]
loc_53d306:
mov edx, dword ptr [esi + eax*4 + 0A4h]
faddp st(1), st(0)
test edx, edx
fild dword ptr [esi + eax*4 + 0A4h]
jge short loc_53d320
fadd dword ptr ds:[unk_858c54]
loc_53d320:
mov edx, dword ptr [esi + eax*4 + 0A8h]
faddp st(1), st(0)
test edx, edx
fild dword ptr [esi + eax*4 + 0A8h]
jge short loc_53d33a
fadd dword ptr ds:[unk_858c54]
loc_53d33a:
mov edx, dword ptr [esi + eax*4 + 0ACh]
faddp st(1), st(0)
test edx, edx
fild dword ptr [esi + eax*4 + 0ACh]
jge short loc_53d354
fadd dword ptr ds:[unk_858c54]
loc_53d354:
mov edx, dword ptr [esi + eax*4 + 0B0h]
faddp st(1), st(0)
test edx, edx
fild dword ptr [esi + eax*4 + 0B0h]
jge short loc_53d36e
fadd dword ptr ds:[unk_858c54]
loc_53d36e:
mov edx, dword ptr [esi + eax*4 + 0B4h]
faddp st(1), st(0)
test edx, edx
fild dword ptr [esi + eax*4 + 0B4h]
jge short loc_53d388
fadd dword ptr ds:[unk_858c54]
loc_53d388:
mov eax, dword ptr [esi + eax*4 + 0B8h]
faddp st(1), st(0)
test eax, eax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
jge short loc_53d3a3
fadd dword ptr ds:[unk_858c54]
loc_53d3a3:
test ecx, ecx
faddp st(1), st(0)
mov dword ptr [esp + 010h], ecx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 010h]
jge short loc_53d3bd
fadd dword ptr ds:[unk_858c54]
loc_53d3bd:
fstp dword ptr [esp + 010h]
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_53d3d2
fstp st(0)
fld dword ptr [esp + 010h]
loc_53d3d2:
fstp dword ptr [esi + edi*4 + 05Ch]
jmp short loc_53d3dc
loc_53d3d8:
mov dword ptr [esi + edi*4 + 05Ch], ebx
loc_53d3dc:
cmp edi, 3
jne short loc_53d3e6
fld dword ptr [esi + 068h]
jmp short loc_53d40a
loc_53d3e6:
cmp edi, ebp
jne short loc_53d3ef
fld dword ptr [esi + 064h]
jmp short loc_53d40a
loc_53d3ef:
call near ptr _ZN6CTimer23GetCyclesPerMillisecondEv
test eax, eax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
jge short loc_53d406
fadd dword ptr ds:[unk_858c54]
loc_53d406:
fdivr dword ptr [esi + edi*4 + 05Ch]
loc_53d40a:
fdiv dword ptr [esi + edi*4 + 06Ch]
fcom dword ptr ds:[unk_863ad8]
fnstsw ax
test ah, 041h
jne short loc_53d425
cmp dword ptr [esi + 014h], ebp
jge short loc_53d425
mov dword ptr [esi + 014h], ebp
jmp short loc_53d441
loc_53d425:
fcom dword ptr ds:[unk_863ad4]
fnstsw ax
test ah, 041h
jne short loc_53d441
mov ecx, dword ptr [esi + 014h]
mov eax, 1
cmp ecx, eax
jge short loc_53d441
mov dword ptr [esi + 014h], eax
loc_53d441:
mov ecx, dword ptr [esi + edi*4 + 04Ch]
fstp dword ptr [esi + edi*4 + 07Ch]
test ecx, ecx
fild dword ptr [esi + edi*4 + 04Ch]
jge short loc_53d457
fadd dword ptr ds:[unk_858c54]
loc_53d457:
fdivr dword ptr [esi + edi*4 + 05Ch]
inc edi
cmp edi, 4
fstp dword ptr [esi + edi*4 + 058h]
jl near ptr loc_53d2c0
pop ebp
loc_53d46a:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_53d477
mov edx, dword ptr [esi + 018h]
mov dword ptr [esi + 014h], edx
loc_53d477:
pop edi
pop esi
pop ebx
add esp, 010h
ret
db 090h,090h
.text ends
end
