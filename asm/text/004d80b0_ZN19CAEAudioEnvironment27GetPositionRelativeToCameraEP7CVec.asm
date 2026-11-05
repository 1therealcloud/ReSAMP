.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _eh_handler_4d80b0:near
extern fZero:byte
extern unk_8ac264:byte
extern unk_8ac268:byte
extern unk_8ac26c:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_b6f99c:byte
public _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_
public loc_4d8118
public loc_4d815a
public loc_4d815f
public loc_4d819e
public loc_4d81b4
public loc_4d81c6
public loc_4d81d2
public loc_4d81d5
public loc_4d81fd
public loc_4d8214
public loc_4d821a
public loc_4d8235
public loc_4d8248
public loc_4d8252
public loc_4d8254
public loc_4d8290
public loc_4d8295
public loc_4d82cf
public loc_4d831b
.text segment byte public use32 'CODE'
_ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_:
push -1
push offset _eh_handler_4d80b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 058h
push esi
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 058h], 0
mov esi, dword ptr [esp + 070h]
test esi, esi
mov dword ptr [esp + 064h], 0
je near ptr loc_4d831b
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
movsx eax, word ptr [eax + unk_b6f1a8]
cmp eax, 7
jl near ptr loc_4d819e
cmp eax, 8
jle short loc_4d8118
cmp eax, 010h
jne near ptr loc_4d819e
loc_4d8118:
push offset unk_b6f99c
lea ecx, [esp + 018h]
call near ptr _ZN7CMatrixaSERKS_
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_8ac26c]
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_8ac26c]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_8ac26c]
fstp dword ptr [esp + 8]
je short loc_4d815a
add eax, 030h
jmp short loc_4d815f
loc_4d815a:
mov eax, offset unk_b6f02c
loc_4d815f:
fsubr dword ptr [eax + 8]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 070h]
fld dword ptr [eax]
fsub dword ptr [esp + 8]
fstp dword ptr [esp + 8]
fld dword ptr [esi + 8]
fsub st(0), st(2)
fstp dword ptr [esp + 070h]
fld dword ptr [esi + 4]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esi]
fsub dword ptr [esp + 8]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 070h]
fld dword ptr [esp + 018h]
fmul st(0), st(3)
jmp near ptr loc_4d82cf
loc_4d819e:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
jne short loc_4d81b4
fld dword ptr ds:[unk_8ac268]
jmp short loc_4d81fd
loc_4d81b4:
mov ecx, dword ptr ds:[unk_b6f03c]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_4d81c6
mov edx, offset unk_b6f02c
loc_4d81c6:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4d81d2
lea eax, [ecx + 030h]
jmp short loc_4d81d5
loc_4d81d2:
add eax, 4
loc_4d81d5:
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax]
fsub dword ptr [edx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fsqrt
loc_4d81fd:
fsub dword ptr ds:[unk_8ac268]
fcom dword ptr ds:[unk_8ac264]
fnstsw ax
test ah, 5
jp short loc_4d8214
fld st(0)
jmp short loc_4d821a
loc_4d8214:
fld dword ptr ds:[unk_8ac264]
loc_4d821a:
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4d8235
mov dword ptr [esp + 070h], 0
jmp short loc_4d8252
loc_4d8235:
fcom dword ptr ds:[unk_8ac264]
fnstsw ax
test ah, 5
jp short loc_4d8248
fstp dword ptr [esp + 070h]
jmp short loc_4d8254
loc_4d8248:
mov ecx, dword ptr ds:[unk_8ac264]
mov dword ptr [esp + 070h], ecx
loc_4d8252:
fstp st(0)
loc_4d8254:
push offset unk_b6f99c
lea ecx, [esp + 018h]
call near ptr _ZN7CMatrixaSERKS_
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 070h]
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 070h]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 070h]
fstp dword ptr [esp + 8]
je short loc_4d8290
add eax, 030h
jmp short loc_4d8295
loc_4d8290:
mov eax, offset unk_b6f02c
loc_4d8295:
fadd dword ptr [eax + 8]
fld dword ptr [esp + 4]
fadd dword ptr [eax + 4]
fld dword ptr [esp + 8]
fadd dword ptr [eax]
fstp dword ptr [esp + 8]
fld dword ptr [esi + 8]
fsub st(0), st(2)
fstp dword ptr [esp + 070h]
fld dword ptr [esi + 4]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esi]
fsub dword ptr [esp + 8]
fld dword ptr [esp + 018h]
fmul st(0), st(2)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 070h]
loc_4d82cf:
faddp st(1), st(0)
mov eax, dword ptr [esp + 06Ch]
fld st(1)
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fchs
fstp dword ptr [eax]
fld dword ptr [esp + 024h]
fmul st(0), st(1)
fld dword ptr [esp + 028h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 070h]
faddp st(1), st(0)
fstp dword ptr [eax + 4]
fld dword ptr [esp + 034h]
fmul st(0), st(1)
fld dword ptr [esp + 038h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 070h]
faddp st(1), st(0)
fstp dword ptr [eax + 8]
fstp st(0)
fstp st(0)
loc_4d831b:
lea ecx, [esp + 014h]
mov dword ptr [esp + 064h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 05Ch]
pop esi
mov dword ptr fs:[0], ecx
add esp, 064h
ret
db 090h,090h,090h,090h
.text ends
end
