.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CSurfaceData__isStairs:near
extern _Pi:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer17bSlowMotionActiveE:byte
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern _ZNK16CPedIntelligence15GetTaskFightingEv:near
extern __CIasin:near
extern __CIpow:near
extern _twoPi:byte
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_surfaceInfos:byte
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_8595ec:byte
extern unk_859ef8:byte
extern unk_86c278:byte
extern unk_86c280:byte
extern unk_86c284:byte
extern unk_86c288:byte
public _ZN4CPed20CalculateNewVelocityEv
public loc_5e4ce5
public loc_5e4d00
public loc_5e4d19
public loc_5e4d25
public loc_5e4d56
public loc_5e4d88
public loc_5e4dde
public loc_5e4de5
public loc_5e4e37
public loc_5e4e3b
public loc_5e4e83
public loc_5e4eb4
public loc_5e4eba
public loc_5e4ed2
public loc_5e4f11
public loc_5e4f1d
public loc_5e4f2d
public loc_5e4f37
public loc_5e4f3d
public loc_5e4fea
public loc_5e5010
public loc_5e5025
public loc_5e504c
public loc_5e5052
public loc_5e5080
public loc_5e509d
public loc_5e50c9
public loc_5e50d3
public loc_5e50db
public loc_5e50ea
public loc_5e5116
public loc_5e5120
public loc_5e5128
public loc_5e5155
public loc_5e519f
public loc_5e51a5
public loc_5e51ca
public loc_5e51f5
public loc_5e52b3
.text segment byte public use32 'CODE'
_ZN4CPed20CalculateNewVelocityEv:
sub esp, 018h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 046Ch]
xor ebx, ebx
test ah, 6
jne near ptr loc_5e4f3d
mov eax, dword ptr [esi + 0530h]
cmp eax, 036h
je near ptr loc_5e4f3d
cmp eax, 037h
je near ptr loc_5e4f3d
cmp eax, 03Fh
je near ptr loc_5e4f3d
fld dword ptr [esi + 0560h]
mov ecx, dword ptr [esi + 0558h]
mov eax, dword ptr [esi + 055Ch]
fmul dword ptr ds:[unk_8595ec]
push ecx
mov dword ptr [esp + 014h], eax
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 010h]
call near ptr _ZN8CGeneral16LimitRadianAngleEf
mov edx, dword ptr [esp + 014h]
fstp dword ptr [esi + 0558h]
push edx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fld dword ptr [esi + 0558h]
fadd dword ptr ds:[_Pi]
add esp, 8
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5e4ce5
fsub dword ptr ds:[_twoPi]
jmp short loc_5e4d00
loc_5e4ce5:
fld dword ptr [esi + 0558h]
fsub dword ptr ds:[_Pi]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5e4d00
fadd dword ptr ds:[_twoPi]
loc_5e4d00:
fsub dword ptr [esi + 0558h]
mov ecx, dword ptr [esi + 0598h]
cmp ecx, ebx
fstp dword ptr [esp + 8]
je short loc_5e4d19
cmp ecx, 1
jne short loc_5e4d25
loc_5e4d19:
mov dword ptr [esi + 0564h], 03F800000h
jmp short loc_5e4d88
loc_5e4d25:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_5e4d56
fld dword ptr [esi + 0564h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5e4d56
mov eax, dword ptr ds:[unk_86c284]
mov dword ptr [esi + 0564h], eax
jmp short loc_5e4d88
loc_5e4d56:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5e4d88
fld dword ptr [esi + 0564h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_5e4d88
fld dword ptr ds:[unk_86c284]
fchs
fstp dword ptr [esi + 0564h]
loc_5e4d88:
fld dword ptr [esi + 0564h]
xor dl, dl
fabs
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 8]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5e4de5
fadd dword ptr [esi + 0558h]
fstp dword ptr [esi + 0558h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_86c288]
fadd dword ptr [esi + 0564h]
fst dword ptr [esi + 0564h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_5e4dde
mov dword ptr [esi + 0564h], 03F800000h
loc_5e4dde:
mov dl, 1
jmp near ptr loc_5e4eba
loc_5e4de5:
fld dword ptr ds:[fMinusOne]
fmul st(0), st(1)
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 041h
jne short loc_5e4e3b
fld dword ptr [esi + 0558h]
fsub st(0), st(1)
fstp dword ptr [esi + 0558h]
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_86c288]
fsubr dword ptr [esi + 0564h]
fst dword ptr [esi + 0564h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jp short loc_5e4e37
mov dword ptr [esi + 0564h], 0BF800000h
loc_5e4e37:
mov dl, 1
jmp short loc_5e4eba
loc_5e4e3b:
cmp ecx, ebx
fstp st(0)
je short loc_5e4e83
cmp ecx, 1
je short loc_5e4e83
fld dword ptr [esp + 8]
fabs
fld dword ptr ds:[unk_86c284]
fmul dword ptr [esp + 0Ch]
fcompp
fnstsw ax
test ah, 5
jp short loc_5e4e83
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esi + 0558h]
fstp dword ptr [esi + 0558h]
fld dword ptr [esi + 0564h]
fmul dword ptr ds:[unk_858b8c]
jmp short loc_5e4eb4
loc_5e4e83:
fld dword ptr [esp + 8]
fadd dword ptr [esi + 0558h]
fstp dword ptr [esi + 0558h]
fld dword ptr [esp + 8]
fabs
fdiv dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_86c284]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5e4eb4
fstp st(0)
fld dword ptr ds:[unk_86c284]
loc_5e4eb4:
fstp dword ptr [esi + 0564h]
loc_5e4eba:
cmp ecx, ebx
je short loc_5e4f1d
cmp ecx, 1
je short loc_5e4f1d
mov eax, dword ptr [esi + 0534h]
cmp eax, 1
je short loc_5e4ed2
cmp eax, ebx
jne short loc_5e4f1d
loc_5e4ed2:
db 03Ah,0D3h ; cmp dl, bl
je short loc_5e4f1d
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
jne short loc_5e4f1d
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence15GetTaskFightingEv
test eax, eax
jne short loc_5e4f1d
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_5e4f11
mov dword ptr [esi + 0534h], 2
jmp short loc_5e4f37
loc_5e4f11:
mov dword ptr [esi + 0534h], 3
jmp short loc_5e4f37
loc_5e4f1d:
mov eax, dword ptr [esi + 0534h]
cmp eax, 2
je short loc_5e4f2d
cmp eax, 3
jne short loc_5e4f37
loc_5e4f2d:
mov dword ptr [esi + 0534h], 1
loc_5e4f37:
mov dword ptr [esi + 0524h], ebx
loc_5e4f3d:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 0580h]
fmul dword ptr [eax + 018h]
mov ecx, dword ptr [esi + 0528h]
fld dword ptr [esi + 057Ch]
shr ecx, 3
test cl, 1
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 0578h]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fstp dword ptr [esp + 8]
fld dword ptr [esi + 0580h]
fmul dword ptr [eax + 8]
fld dword ptr [esi + 057Ch]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esi + 0578h]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 0Ch]
je near ptr loc_5e5155
cmp dword ptr [esi + 0530h], 036h
mov dword ptr [esp + 010h], 0
je near ptr loc_5e509d
test dword ptr [esi + 0474h], 0100000h
jne near ptr loc_5e5080
cmp dword ptr [esi + 0534h], 4
jl short loc_5e4fea
movzx edx, byte ptr [esi + 0BAh]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isStairs
test al, al
jne short loc_5e4fea
mov eax, dword ptr [esi + 0478h]
test ah, 040h
je near ptr loc_5e5080
loc_5e4fea:
fld dword ptr [esi + 0518h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp short loc_5e5010
fld dword ptr [esi + 0520h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_5e5025
loc_5e5010:
fld dword ptr ds:[unk_86c280]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fstp dword ptr [esp + 010h]
loc_5e5025:
fld dword ptr [esi + 0518h]
fabs
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne short loc_5e504c
fld dword ptr [esp + 010h]
fmul dword ptr [esi + 0518h]
fstp dword ptr [esi + 0518h]
jmp short loc_5e5052
loc_5e504c:
mov dword ptr [esi + 0518h], ebx
loc_5e5052:
fld dword ptr [esi + 0520h]
fabs
fcomp dword ptr ds:[unk_858b38]
fnstsw ax
test ah, 041h
jne near ptr loc_5e519f
fld dword ptr [esp + 010h]
fmul dword ptr [esi + 0520h]
fstp dword ptr [esi + 0520h]
jmp near ptr loc_5e51a5
loc_5e5080:
cmp dword ptr [esi + 0530h], 036h
je short loc_5e509d
test dword ptr [esi + 0474h], 0100000h
jne short loc_5e509d
mov dword ptr [esi + 0520h], ebx
jmp short loc_5e50ea
loc_5e509d:
fld dword ptr ds:[fMinusOne]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
je short loc_5e50c9
fld dword ptr ds:[fOne]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_5e50d3
mov dword ptr [esp + 010h], 03F800000h
jmp short loc_5e50db
loc_5e50c9:
mov dword ptr [esp + 010h], 0BF800000h
jmp short loc_5e50db
loc_5e50d3:
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], eax
loc_5e50db:
fld dword ptr [esp + 010h]
call near ptr __CIasin
fstp dword ptr [esi + 0520h]
loc_5e50ea:
fld dword ptr ds:[fMinusOne]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 041h
je short loc_5e5116
fld dword ptr ds:[fOne]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_5e5120
mov dword ptr [esp + 010h], 03F800000h
jmp short loc_5e5128
loc_5e5116:
mov dword ptr [esp + 010h], 0BF800000h
jmp short loc_5e5128
loc_5e5120:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esp + 010h], ecx
loc_5e5128:
fld dword ptr [esp + 010h]
call near ptr __CIasin
fld dword ptr ds:[fOne]
fsub dword ptr ds:[unk_86c278]
fmulp st(1), st(0)
fld dword ptr ds:[unk_86c278]
fmul dword ptr [esi + 0518h]
faddp st(1), st(0)
fstp dword ptr [esi + 0518h]
jmp short loc_5e51a5
loc_5e5155:
cmp dword ptr [esi + 0534h], 4
jl short loc_5e51a5
mov eax, dword ptr [esi + 0598h]
cmp eax, ebx
je short loc_5e51a5
cmp eax, 1
je short loc_5e51a5
fld dword ptr [esi + 0520h]
fabs
fcomp dword ptr ds:[unk_858b38]
fnstsw ax
test ah, 041h
jne short loc_5e519f
fld dword ptr ds:[unk_86c280]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 0520h]
fstp dword ptr [esi + 0520h]
loc_5e519f:
mov dword ptr [esi + 0520h], ebx
loc_5e51a5:
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5e51ca
fstp st(0)
fld dword ptr ds:[fZero]
loc_5e51ca:
fsqrt
fstp dword ptr [esp + 8]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5e51f5
fstp st(0)
fld dword ptr ds:[fZero]
loc_5e51f5:
fld dword ptr [esp + 8]
mov dword ptr [esi + 0550h], ebx
mov dword ptr [esi + 0554h], ebx
fmul dword ptr [esi + 04DCh]
mov eax, dword ptr [esi + 014h]
add eax, 010h
fld st(0)
fmul dword ptr [eax]
fxch st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 018h]
fadd dword ptr [esi + 0550h]
fstp dword ptr [esi + 0550h]
fld dword ptr [esp + 018h]
fadd dword ptr [esi + 0554h]
fstp dword ptr [esi + 0554h]
mov eax, dword ptr [esi + 014h]
fsqrt
fmul dword ptr [esi + 04D8h]
fld st(0)
fmul dword ptr [eax]
fxch st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 018h]
fadd dword ptr [esi + 0550h]
fstp dword ptr [esi + 0550h]
fld dword ptr [esp + 018h]
fadd dword ptr [esi + 0554h]
fstp dword ptr [esi + 0554h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp short loc_5e52b3
cmp byte ptr ds:[_ZN6CTimer17bSlowMotionActiveE], bl
jne short loc_5e52b3
fld dword ptr [esi + 0550h]
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esi + 0550h]
fld dword ptr [esi + 0554h]
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esi + 0554h]
pop esi
pop ebx
add esp, 018h
ret
loc_5e52b3:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld st(0)
fmul dword ptr [esi + 0550h]
fstp dword ptr [esi + 0550h]
fmul dword ptr [esi + 0554h]
fstp dword ptr [esi + 0554h]
pop esi
pop ebx
add esp, 018h
ret
db 090h
.text ends
end
