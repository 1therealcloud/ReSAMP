.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern sub_50dd70:near
extern sub_517130:near
extern sub_517400:near
extern unk_858b8c:byte
extern unk_8cc488:byte
extern unk_8ccb9c:byte
extern unk_8ccba0:byte
extern unk_8ccba4:byte
extern unk_8ccbc8:byte
extern unk_8ccde0:byte
extern unk_8ccde4:byte
extern unk_8ccde8:byte
extern unk_8ccdec:byte
extern unk_b6ec78:byte
extern unk_b6f059:byte
extern unk_b700d4:byte
extern unk_b700d8:byte
public _ZN4CCam20Process_DW_PlaneCam3Eb
public loc_51d1b4
public loc_51d210
public loc_51d34c
public loc_51d352
public loc_51d363
public loc_51d36a
public loc_51d379
public loc_51d38c
.text segment byte public use32 'CODE'
_ZN4CCam20Process_DW_PlaneCam3Eb:
sub esp, 0D4h
push ebx
push ebp
xor ebx, ebx
mov ebp, ecx
mov byte ptr ds:[unk_b6f059], bl
mov eax, dword ptr [ebp + 021Ch]
cmp eax, ebx
push esi
push edi
je near ptr loc_51d36a
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 2
jne near ptr loc_51d36a
lea ecx, [esp + 078h]
push ecx
lea edx, [esp + 058h]
push edx
lea eax, [esp + 044h]
push eax
lea ecx, [esp + 064h]
push ecx
lea edx, [esp + 070h]
push edx
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 084h]
push ecx
lea edx, [esp + 064h]
push edx
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 050h]
push ecx
lea edx, [esp + 060h]
push edx
lea eax, [esp + 03Ch]
push eax
mov ecx, ebp
call near ptr sub_517130
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_8ccdec]
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fnstsw ax
test ah, 5
jnp near ptr loc_51d363
mov ecx, dword ptr ds:[unk_8cc488]
mov edi, dword ptr [esp + 010h]
mov eax, 040h
cmp ecx, eax
jne short loc_51d1b4
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov edx, dword ptr ds:[unk_8ccb9c]
dec ecx
cmp edx, ecx
jae short loc_51d210
loc_51d1b4:
mov edx, dword ptr ds:[unk_8ccbc8]
push ebx
push ebx
push ebx
push ebx
push ebx
push ebx
push 1
mov dword ptr ds:[unk_8cc488], eax
push 1
add edx, esi
lea eax, [esp + 058h]
push eax
lea ecx, [esp + 0B0h]
mov dword ptr ds:[unk_8ccba4], edx
push ecx
lea edx, [esp + 03Ch]
push edx
lea eax, [esp + 058h]
push eax
mov byte ptr ds:[unk_b6ec78], bl
mov dword ptr ds:[unk_8ccba0], esi
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], edi
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 030h
db 03Ah,0C3h ; cmp al, bl
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], ebx
jne near ptr loc_51d363
loc_51d210:
mov eax, dword ptr ds:[unk_8ccba0]
mov ecx, dword ptr ds:[unk_8ccba4]
sub esi, eax
sub ecx, eax
mov dword ptr [esp + 010h], esi
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ecx
movsx edx, word ptr [edi + 022h]
fidiv dword ptr [esp + 010h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
push ebx
push ebx
push ebx
push ebx
push ebx
push ebx
push 1
push 1
fstp dword ptr [esp + 030h]
fld dword ptr [eax + 010h]
fsub dword ptr [eax + 4]
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], edi
fmul dword ptr ds:[unk_858b8c]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr ds:[unk_8ccde8]
fld dword ptr [esp + 040h]
fmul dword ptr ds:[unk_8ccde8]
fld dword ptr [esp + 044h]
fmul dword ptr ds:[unk_8ccde8]
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_8ccde8]
fstp dword ptr [esp + 064h]
fxch st(1)
fadd dword ptr [esp + 04Ch]
fstp dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 040h]
fld dword ptr [esp + 050h]
mov dword ptr [esp + 034h], ecx
fadd st(0), st(1)
lea ecx, [esp + 07Ch]
push ecx
lea ecx, [esp + 050h]
fstp dword ptr [esp + 048h]
mov edx, dword ptr [esp + 048h]
fstp st(0)
mov dword ptr [esp + 03Ch], edx
fld dword ptr [esp + 068h]
lea edx, [esp + 0DCh]
fadd dword ptr [esp + 058h]
push edx
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 070h]
mov eax, dword ptr [esp + 050h]
fmul dword ptr ds:[unk_8ccde4]
mov dword ptr [esp + 044h], eax
fld dword ptr [esp + 074h]
lea eax, [esp + 03Ch]
fmul dword ptr ds:[unk_8ccde4]
push eax
fld dword ptr [esp + 07Ch]
fmul dword ptr ds:[unk_8ccde4]
fstp dword ptr [esp + 070h]
fxch st(1)
fadd dword ptr [esp + 04Ch]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 044h]
fadd st(0), st(1)
fstp dword ptr [esp + 044h]
fstp st(0)
fld dword ptr [esp + 048h]
fadd dword ptr [esp + 070h]
fstp dword ptr [esp + 048h]
push ecx
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
mov cl, byte ptr ds:[unk_b700d8]
mov edx, dword ptr ds:[unk_8ccde0]
add esp, 030h
neg al
sbb al, al
inc al
test cl, 1
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], ebx
jne short loc_51d34c
or dword ptr ds:[unk_b700d8], 1
mov ecx, edx
jmp short loc_51d352
loc_51d34c:
mov ecx, dword ptr ds:[unk_b700d4]
loc_51d352:
db 03Ah,0C3h ; cmp al, bl
jne short loc_51d379
mov edx, ecx
dec ecx
test edx, edx
mov dword ptr ds:[unk_b700d4], ecx
jne short loc_51d38c
loc_51d363:
mov byte ptr ds:[unk_b6ec78], 1
loc_51d36a:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 0D4h
ret 4
loc_51d379:
mov eax, ecx
inc ecx
cmp eax, edx
mov dword ptr ds:[unk_b700d4], ecx
jle short loc_51d38c
mov dword ptr ds:[unk_b700d4], edx
loc_51d38c:
mov ecx, dword ptr [esp + 010h]
push ebx
push ecx
lea edx, [esp + 034h]
push edx
lea eax, [esp + 020h]
push eax
push 01Ch
mov ecx, ebp
call near ptr sub_517400
test al, al
jne short loc_51d363
push 03F800000h
push 040A00000h
push 0428C0000h
push ebx
lea ecx, [esp + 03Ch]
push ecx
lea edx, [esp + 028h]
push edx
mov ecx, ebp
call near ptr sub_50dd70
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 0D4h
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
