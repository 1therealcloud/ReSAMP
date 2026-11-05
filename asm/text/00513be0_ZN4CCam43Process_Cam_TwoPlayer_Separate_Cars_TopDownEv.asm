.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CWorld7PlayersE:byte
extern fOne:byte
extern fZero:byte
extern unk_85862c:byte
extern unk_858b4c:byte
extern unk_858b8c:byte
extern unk_858ca4:byte
extern unk_858f34:byte
extern unk_8631d0:byte
extern unk_8cccb8:byte
extern unk_b7cf28:byte
public _ZN4CCam43Process_Cam_TwoPlayer_Separate_Cars_TopDownEv
public loc_513c06
public loc_513c1b
public loc_513c28
public loc_513c35
public loc_513c6f
public loc_513c79
public loc_513cb9
public loc_513cbd
public loc_513ccd
public loc_513cd3
public loc_513cfe
public loc_513d28
public loc_513d32
public loc_513d55
.text segment byte public use32 'CODE'
_ZN4CCam43Process_Cam_TwoPlayer_Separate_Cars_TopDownEv:
sub esp, 02Ch
push ebx
mov dword ptr [ecx + 0B4h], 042A00000h
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
push ebp
mov ebp, dword ptr [eax + 058Ch]
test ebp, ebp
push esi
push edi
mov dword ptr [esp + 014h], ebp
jne short loc_513c06
mov ebp, eax
loc_513c06:
mov eax, dword ptr ds:[unk_b7cf28]
mov ebx, dword ptr [eax + 058Ch]
test ebx, ebx
mov dword ptr [esp + 010h], ebx
jne short loc_513c1b
mov ebx, eax
loc_513c1b:
mov esi, dword ptr [ebx + 014h]
test esi, esi
lea edx, [esi + 030h]
jne short loc_513c28
lea edx, [ebx + 4]
loc_513c28:
mov edi, dword ptr [ebp + 014h]
test edi, edi
lea eax, [edi + 030h]
jne short loc_513c35
lea eax, [ebp + 4]
loc_513c35:
test esi, esi
fld dword ptr [edx]
fadd dword ptr [eax]
fld dword ptr [eax + 4]
fadd dword ptr [edx + 4]
fld dword ptr [eax + 8]
fadd dword ptr [edx + 8]
lea edx, [esi + 030h]
fstp dword ptr [esp + 038h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b8c]
jne short loc_513c6f
lea edx, [ebx + 4]
loc_513c6f:
test edi, edi
lea eax, [edi + 030h]
jne short loc_513c79
lea eax, [ebp + 4]
loc_513c79:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 014h]
test eax, eax
fsub dword ptr [edx + 8]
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
je short loc_513cbd
mov edx, dword ptr [esp + 010h]
test edx, edx
je short loc_513cb9
fld dword ptr ds:[fOne]
jmp short loc_513cd3
loc_513cb9:
test eax, eax
jne short loc_513ccd
loc_513cbd:
mov eax, dword ptr [esp + 010h]
test eax, eax
jne short loc_513ccd
fld dword ptr ds:[unk_8631d0]
jmp short loc_513cd3
loc_513ccd:
fld dword ptr ds:[unk_858f34]
loc_513cd3:
fld st(0)
fsub dword ptr [ecx + 0D8h]
fst dword ptr [esp + 014h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b4c]
fstp dword ptr [esp + 010h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_513cfe
fchs
loc_513cfe:
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jnp short loc_513d32
fstp st(0)
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_513d28
fld dword ptr [ecx + 0D8h]
fsub dword ptr [esp + 010h]
jmp short loc_513d32
loc_513d28:
fld dword ptr [esp + 010h]
fadd dword ptr [ecx + 0D8h]
loc_513d32:
fstp dword ptr [ecx + 0D8h]
fadd dword ptr ds:[unk_85862c]
fld dword ptr ds:[unk_858ca4]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_513d55
fstp st(0)
fld dword ptr ds:[unk_858ca4]
loc_513d55:
fmul dword ptr [ecx + 0D8h]
lea eax, [ecx + 019Ch]
fld dword ptr ds:[unk_8cccb8]
mov edi, eax
fsin
mov dword ptr [esp + 018h], 0
mov ebx, dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_8cccb8]
fcos
fchs
fstp dword ptr [esp + 020h]
fld dword ptr ds:[fZero]
fmul st(0), st(1)
fld dword ptr [esp + 01Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 020h]
fmul st(0), st(2)
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 024h]
fsub st(0), st(1)
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [edi], eax
fstp st(0)
mov dword ptr [esp + 024h], 0
fstp st(0)
fxch st(1)
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
fsub dword ptr [esp + 038h]
mov dword ptr [edi + 4], edx
fstp dword ptr [esp + 02Ch]
mov esi, dword ptr [esp + 02Ch]
fld dword ptr [esp + 020h]
mov dword ptr [edi + 8], esi
fchs
lea edi, [ecx + 0190h]
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 01Ch]
mov dword ptr [edi + 4], ebx
mov ebx, dword ptr [esp + 020h]
mov dword ptr [edi + 8], ebx
mov edi, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 024h]
mov dword ptr [esp + 02Ch], edi
lea edi, [ecx + 01B4h]
mov dword ptr [edi], ebx
fstp dword ptr [esp + 028h]
mov ebx, dword ptr [esp + 028h]
mov dword ptr [edi + 4], ebx
mov ebx, dword ptr [esp + 02Ch]
add ecx, 0148h
mov dword ptr [ecx], eax
mov dword ptr [edi + 8], ebx
pop edi
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], esi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
