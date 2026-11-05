.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CTimeCycle10m_NumBoxesE:byte
extern fOne:byte
extern fZero:byte
extern unk_858b3c:byte
extern unk_859040:byte
extern unk_85950c:byte
extern unk_b7c55c:byte
public _ZN10CTimeCycle16FindTimeCycleBoxE7CVectorPP13CTimeCycleBoxPfbbS2_
public loc_560000
public loc_560030
public loc_560043
public loc_5600fb
public loc_56010c
public loc_560112
public loc_560129
public loc_56013c
public loc_560142
public loc_560159
public loc_56016c
public loc_560172
public loc_5601a5
public loc_5601a7
public loc_5601b9
public loc_5601bd
.text segment byte public use32 'CODE'
_ZN10CTimeCycle16FindTimeCycleBoxE7CVectorPP13CTimeCycleBoxPfbbS2_:
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
push edi
mov edi, dword ptr [esp + 01Ch]
mov dword ptr [edi], 0
mov dword ptr [esi], 0
mov eax, dword ptr ds:[_ZN10CTimeCycle10m_NumBoxesE]
xor ebp, ebp
test eax, eax
jle near ptr loc_5601b9
push ebx
mov ebx, dword ptr [esp + 030h]
mov ecx, offset unk_b7c55c
loc_560000:
lea edx, [ecx - 0Ch]
test edx, edx
je near ptr loc_5601a7
mov al, byte ptr [esp + 028h]
test al, al
je short loc_560030
movzx eax, byte ptr [ecx + 0Eh]
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_85950c]
fnstsw ax
test ah, 044h
jnp near ptr loc_5601a7
loc_560030:
mov al, byte ptr [esp + 02Ch]
test al, al
je short loc_560043
cmp word ptr [ecx + 0Ch], 0
je near ptr loc_5601a7
loc_560043:
cmp edx, ebx
je near ptr loc_5601a7
mov edx, dword ptr [ecx + 018h]
fld dword ptr [ecx - 0Ch]
mov dword ptr [esp + 020h], edx
fsub dword ptr [esp + 020h]
lea edx, [ecx - 0Ch]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp near ptr loc_5601a7
fld dword ptr [ecx - 8]
fsub dword ptr [esp + 020h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jp near ptr loc_5601a7
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_859040]
fstp dword ptr [esp + 024h]
fld dword ptr [ecx - 4]
fsub dword ptr [esp + 024h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp near ptr loc_5601a7
fld dword ptr [esp + 020h]
fadd dword ptr [ecx]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 1
jne near ptr loc_5601a7
fld dword ptr [esp + 020h]
fadd dword ptr [ecx + 4]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 1
jne near ptr loc_5601a7
fld dword ptr [esp + 024h]
fadd dword ptr [ecx + 8]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 1
jne near ptr loc_5601a7
fld dword ptr [esp + 014h]
fcomp dword ptr [ecx]
fld dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_5600fb
fsub dword ptr [ecx]
jmp short loc_560112
loc_5600fb:
fcomp dword ptr [edx]
fnstsw ax
test ah, 5
jp short loc_56010c
fld dword ptr [edx]
fsub dword ptr [esp + 014h]
jmp short loc_560112
loc_56010c:
fld dword ptr ds:[fZero]
loc_560112:
fld dword ptr [esp + 018h]
fcomp dword ptr [ecx + 4]
fld dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_560129
fsub dword ptr [ecx + 4]
jmp short loc_560142
loc_560129:
fcomp dword ptr [ecx - 8]
fnstsw ax
test ah, 5
jp short loc_56013c
fld dword ptr [ecx - 8]
fsub dword ptr [esp + 018h]
jmp short loc_560142
loc_56013c:
fld dword ptr ds:[fZero]
loc_560142:
fld dword ptr [esp + 01Ch]
fcomp dword ptr [ecx + 8]
fld dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_560159
fsub dword ptr [ecx + 8]
jmp short loc_560172
loc_560159:
fcomp dword ptr [ecx - 4]
fnstsw ax
test ah, 5
jp short loc_56016c
fld dword ptr [ecx - 4]
fsub dword ptr [esp + 01Ch]
jmp short loc_560172
loc_56016c:
fld dword ptr ds:[fZero]
loc_560172:
fmul dword ptr ds:[unk_858b3c]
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
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_5601bd
mov dword ptr [edi], edx
mov dword ptr [esi], 03F800000h
loc_5601a5:
fstp st(0)
loc_5601a7:
mov eax, dword ptr ds:[_ZN10CTimeCycle10m_NumBoxesE]
inc ebp
add ecx, 028h
cmp ebp, eax
jl near ptr loc_560000
pop ebx
loc_5601b9:
pop edi
pop esi
pop ebp
ret
loc_5601bd:
fdiv dword ptr [esp + 020h]
fsubr dword ptr ds:[fOne]
fcom dword ptr [esi]
fnstsw ax
test ah, 041h
jne short loc_5601a5
mov dword ptr [edi], edx
fstp dword ptr [esi]
jmp short loc_5601a7
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
