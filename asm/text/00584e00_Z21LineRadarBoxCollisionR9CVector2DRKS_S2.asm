.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
public _Z21LineRadarBoxCollisionR9CVector2DRKS_S2_
public loc_584ea0
public loc_584ea4
public loc_584f29
public loc_584f2d
public loc_584fae
public loc_584fb2
public loc_585027
public loc_585029
public loc_58502d
.text segment byte public use32 'CODE'
_Z21LineRadarBoxCollisionR9CVector2DRKS_S2_:
fld dword ptr ds:[fOne]
mov ecx, dword ptr [esp + 8]
fld dword ptr ds:[fMinusOne]
mov edx, dword ptr [esp + 4]
fsub dword ptr [ecx]
push esi
fld dword ptr ds:[fMinusOne]
mov esi, dword ptr [esp + 010h]
fsub dword ptr [esi]
push edi
or edi, 0FFFFFFFFh
fld st(0)
fmul st(0), st(2)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_584ea0
fld st(1)
fsub st(0), st(1)
fdivr st(0), st(2)
fstp dword ptr [esp + 014h]
fstp st(0)
fstp st(0)
fld dword ptr [esi + 4]
fsub dword ptr [ecx + 4]
fmul dword ptr [esp + 014h]
fadd dword ptr [ecx + 4]
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 1
jne short loc_584ea4
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp short loc_584ea4
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp short loc_584ea4
mov eax, dword ptr [esp + 010h]
fstp st(0)
fld dword ptr [esp + 014h]
mov dword ptr [edx], 0BF800000h
mov dword ptr [edx + 4], eax
mov edi, 3
jmp short loc_584ea4
loc_584ea0:
fstp st(0)
fstp st(0)
loc_584ea4:
fld dword ptr [ecx]
fsub dword ptr ds:[fOne]
fld dword ptr [esi]
fsub dword ptr ds:[fOne]
fld st(0)
fmul st(0), st(2)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_584f29
fld st(1)
fsub st(0), st(1)
fdivr st(0), st(2)
fstp dword ptr [esp + 014h]
fstp st(0)
fstp st(0)
fld dword ptr [esi + 4]
fsub dword ptr [ecx + 4]
fmul dword ptr [esp + 014h]
fadd dword ptr [ecx + 4]
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 1
jne short loc_584f2d
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp short loc_584f2d
fld dword ptr [esp + 014h]
fcomp st(1)
fnstsw ax
test ah, 041h
jp short loc_584f2d
mov eax, dword ptr [esp + 010h]
fstp st(0)
fld dword ptr [esp + 014h]
mov dword ptr [edx], 03F800000h
mov dword ptr [edx + 4], eax
mov edi, 1
jmp short loc_584f2d
loc_584f29:
fstp st(0)
fstp st(0)
loc_584f2d:
fld dword ptr ds:[fMinusOne]
fsub dword ptr [ecx + 4]
fld dword ptr ds:[fMinusOne]
fsub dword ptr [esi + 4]
fld st(0)
fmul st(0), st(2)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_584fae
fld st(1)
fsub st(0), st(1)
fdivr st(0), st(2)
fstp dword ptr [esp + 014h]
fstp st(0)
fstp st(0)
fld dword ptr [esi]
fsub dword ptr [ecx]
fmul dword ptr [esp + 014h]
fadd dword ptr [ecx]
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 1
jne short loc_584fb2
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp short loc_584fb2
fld dword ptr [esp + 014h]
fcomp st(1)
fnstsw ax
test ah, 041h
jp short loc_584fb2
mov eax, dword ptr [esp + 010h]
fstp st(0)
fld dword ptr [esp + 014h]
mov dword ptr [edx], eax
mov dword ptr [edx + 4], 0BF800000h
xor edi, edi
jmp short loc_584fb2
loc_584fae:
fstp st(0)
fstp st(0)
loc_584fb2:
fld dword ptr [ecx + 4]
fsub dword ptr ds:[fOne]
fld dword ptr [esi + 4]
fsub dword ptr ds:[fOne]
fld st(0)
fmul st(0), st(2)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_585027
fld st(1)
fsub st(0), st(1)
fdivp st(2), st(0)
fstp st(0)
fld dword ptr [esi]
fsub dword ptr [ecx]
fmul st(0), st(1)
fadd dword ptr [ecx]
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 1
jne short loc_585029
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp short loc_585029
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jp short loc_58502d
mov ecx, dword ptr [esp + 010h]
pop edi
mov dword ptr [edx], ecx
mov dword ptr [edx + 4], 03F800000h
mov eax, 2
pop esi
ret
loc_585027:
fstp st(0)
loc_585029:
fstp st(0)
fstp st(0)
loc_58502d:
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
