.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventAttractor__ctor:near
extern CEventAttractor__dtor:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern __ftol2:near
extern __vt__CEventScriptedAttractor:byte
extern _eh_handler_6060a0:near
extern _floor:near
extern dummy_5FE960:near
extern sub_5fff90:near
extern sub_5fffd0:near
extern sub_600180:near
extern sub_6034b0:near
extern sub_603570:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_86c52c:byte
extern unk_c3a1a0:byte
extern unk_c3a200:byte
extern unk_c3ab00:byte
public sub_6060a0
public loc_606113
public loc_60613a
public loc_60614d
public loc_606186
public loc_606189
public loc_6061c0
public loc_6061c3
public loc_6061f0
public loc_6061f8
public loc_606204
public loc_606207
public loc_60623f
public loc_606242
public loc_60626e
public loc_606270
public loc_60627c
public loc_60627f
public loc_6062bb
public loc_6062be
public loc_6062eb
public loc_6062ef
public loc_6062fb
public loc_6062fe
public loc_606336
public loc_606339
public loc_606367
public loc_60636b
public loc_606380
public loc_6063a0
public loc_6063b4
public loc_6063c2
public loc_606401
public loc_606412
public loc_606424
public loc_606440
public loc_60645d
public loc_606468
public loc_6064b8
public loc_60650b
public loc_606519
public loc_60654d
public loc_606551
public loc_60655e
public loc_606561
.text segment byte public use32 'CODE'
sub_6060a0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6060a0
push eax
mov dword ptr fs:[0], esp
sub esp, 050h
push ebp
mov ebp, ecx
cmp byte ptr [ebp], 0
je near ptr loc_606561
push ebx
push esi
push edi
mov edi, dword ptr [esp + 070h]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
jne near ptr loc_60655e
mov eax, dword ptr [edi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_606113
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0E9h
jne short loc_606113
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ebp + 4], eax
mov dword ptr [ebp + 8], 0BB8h
mov byte ptr [ebp + 0Ch], 1
jmp near ptr loc_60655e
loc_606113:
mov al, byte ptr [ebp + 0Ch]
test al, al
mov edx, 05DCh
jne short loc_60613a
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ebp + 4], ecx
mov dword ptr [ebp + 8], edx
mov byte ptr [ebp + 0Ch], 1
mov al, byte ptr [ebp + 0Ch]
test al, al
je near ptr loc_60655e
loc_60613a:
mov al, byte ptr [ebp + 0Dh]
test al, al
je short loc_60614d
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ebp + 4], eax
mov byte ptr [ebp + 0Dh], 0
loc_60614d:
mov eax, dword ptr [ebp + 8]
mov ebx, dword ptr [ebp + 4]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, ebx
cmp ecx, eax
sbb al, al
inc al
test al, al
je near ptr loc_60655e
mov dword ptr [ebp + 4], ecx
mov ecx, ebp
mov dword ptr [ebp + 8], edx
mov byte ptr [ebp + 0Ch], 1
call near ptr sub_5fff90
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_606186
add eax, 030h
jmp short loc_606189
loc_606186:
lea eax, [edi + 4]
loc_606189:
fld dword ptr [eax]
sub esp, 8
fsub dword ptr ds:[unk_86c52c]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_6061f0
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6061c0
add eax, 030h
jmp short loc_6061c3
loc_6061c0:
lea eax, [edi + 4]
loc_6061c3:
fld dword ptr [eax]
sub esp, 8
fsub dword ptr ds:[unk_86c52c]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 014h], eax
jmp short loc_6061f8
loc_6061f0:
mov dword ptr [esp + 014h], 0
loc_6061f8:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_606204
add eax, 030h
jmp short loc_606207
loc_606204:
lea eax, [edi + 4]
loc_606207:
fld dword ptr [eax + 4]
sub esp, 8
fsub dword ptr ds:[unk_86c52c]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_60626e
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_60623f
add eax, 030h
jmp short loc_606242
loc_60623f:
lea eax, [edi + 4]
loc_606242:
fld dword ptr [eax + 4]
sub esp, 8
fsub dword ptr ds:[unk_86c52c]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, eax
jmp short loc_606270
loc_60626e:
xor esi, esi
loc_606270:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_60627c
add eax, 030h
jmp short loc_60627f
loc_60627c:
lea eax, [edi + 4]
loc_60627f:
fld dword ptr ds:[unk_86c52c]
sub esp, 8
fadd dword ptr [eax]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebx, 077h
cmp eax, ebx
jge short loc_6062eb
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6062bb
add eax, 030h
jmp short loc_6062be
loc_6062bb:
lea eax, [edi + 4]
loc_6062be:
fld dword ptr ds:[unk_86c52c]
sub esp, 8
fadd dword ptr [eax]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 070h], eax
jmp short loc_6062ef
loc_6062eb:
mov dword ptr [esp + 070h], ebx
loc_6062ef:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6062fb
add eax, 030h
jmp short loc_6062fe
loc_6062fb:
lea eax, [edi + 4]
loc_6062fe:
fld dword ptr ds:[unk_86c52c]
sub esp, 8
fadd dword ptr [eax + 4]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, ebx
jge short loc_606367
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_606336
add eax, 030h
jmp short loc_606339
loc_606336:
lea eax, [edi + 4]
loc_606339:
fld dword ptr ds:[unk_86c52c]
sub esp, 8
fadd dword ptr [eax + 4]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
jmp short loc_60636b
loc_606367:
mov dword ptr [esp + 010h], ebx
loc_60636b:
cmp esi, dword ptr [esp + 010h]
mov eax, esi
mov dword ptr [esp + 018h], eax
jg near ptr loc_606412
jmp short loc_606380
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_606380:
mov esi, dword ptr [esp + 014h]
cmp esi, dword ptr [esp + 070h]
jg short loc_606401
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
and eax, 0Fh
shl eax, 4
mov dword ptr [esp + 01Ch], ecx
mov ebx, eax
loc_6063a0:
xor ecx, ecx
test esi, esi
setle cl
dec ecx
and ecx, esi
cmp ecx, 077h
jl short loc_6063b4
mov ecx, 077h
loc_6063b4:
mov eax, dword ptr [esp + 01Ch]
cmp eax, 077h
jl short loc_6063c2
mov eax, 077h
loc_6063c2:
imul eax, eax, 078h
add eax, ecx
lea eax, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push edi
push eax
mov ecx, ebp
call near ptr sub_6034b0
mov eax, esi
and eax, 0Fh
add eax, ebx
lea eax, [eax + eax*2]
lea eax, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push edi
add eax, 8
push eax
mov ecx, ebp
call near ptr sub_6034b0
mov eax, dword ptr [esp + 070h]
inc esi
cmp esi, eax
jle short loc_6063a0
mov eax, dword ptr [esp + 018h]
loc_606401:
mov ecx, dword ptr [esp + 010h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 018h], eax
jle near ptr loc_606380
loc_606412:
mov dword ptr [esp + 070h], 0
mov ebx, offset unk_c3ab00
mov esi, offset unk_c3a200
loc_606424:
mov edx, dword ptr [esp + 070h]
mov al, byte ptr [edx + unk_c3a1a0]
test al, al
je short loc_606468
mov al, byte ptr [esi + 020h]
test al, al
je short loc_60645d
movsx ecx, word ptr [edi + 022h]
xor eax, eax
nop
loc_606440:
cmp ecx, dword ptr [esi + eax*4]
je short loc_60645d
inc eax
cmp eax, 4
jl short loc_606440
mov eax, dword ptr [edi + 0598h]
push eax
mov ecx, esi
call near ptr dummy_5FE960
test al, al
je short loc_606468
loc_60645d:
push edi
push 0
push ebx
mov ecx, ebp
call near ptr sub_5fffd0
loc_606468:
mov eax, dword ptr [esp + 070h]
inc eax
add esi, 024h
add ebx, 040h
cmp esi, offset unk_c3ab00
mov dword ptr [esp + 070h], eax
jl short loc_606424
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 074h]
xor ebx, ebx
push ecx
mov ecx, ebp
mov dword ptr [esp + 078h], ebx
mov dword ptr [esp + 020h], ebx
call near ptr sub_600180
mov esi, dword ptr [esp + 070h]
cmp esi, ebx
je near ptr loc_60655e
cmp esi, dword ptr [ebp + 010h]
mov ebx, dword ptr [esp + 018h]
jne short loc_6064b8
cmp dword ptr [ebp + 014h], ebx
je near ptr loc_60655e
loc_6064b8:
cmp byte ptr [esi + 034h], 7
jne short loc_606519
push esi
call near ptr sub_603570
add esp, 4
cmp eax, edi
jne near ptr loc_60655e
push 0
push ebx
push esi
lea ecx, [esp + 02Ch]
call near ptr CEventAttractor__ctor
mov dword ptr [esp + 020h], offset __vt__CEventScriptedAttractor
mov edi, dword ptr [edi + 047Ch]
push 0
lea edx, [esp + 024h]
push edx
lea ecx, [edi + 068h]
mov dword ptr [esp + 070h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
test eax, eax
je short loc_60650b
mov dword ptr [ebp + 014h], ebx
mov dword ptr [ebp + 010h], esi
loc_60650b:
mov dword ptr [esp + 020h], offset __vt__CEventScriptedAttractor
lea ecx, [esp + 020h]
jmp short loc_606551
loc_606519:
push 0
push ebx
push esi
lea ecx, [esp + 04Ch]
call near ptr CEventAttractor__ctor
mov edi, dword ptr [edi + 047Ch]
push 0
lea eax, [esp + 044h]
push eax
lea ecx, [edi + 068h]
mov dword ptr [esp + 070h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
test eax, eax
je short loc_60654d
mov dword ptr [ebp + 014h], ebx
mov dword ptr [ebp + 010h], esi
loc_60654d:
lea ecx, [esp + 040h]
loc_606551:
mov dword ptr [esp + 068h], 0FFFFFFFFh
call near ptr CEventAttractor__dtor
loc_60655e:
pop edi
pop esi
pop ebx
loc_606561:
mov ecx, dword ptr [esp + 054h]
pop ebp
mov dword ptr fs:[0], ecx
add esp, 05Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
