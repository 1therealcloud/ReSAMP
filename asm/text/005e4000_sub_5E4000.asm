.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _twoPi:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern unk_858cc4:byte
public _sub_5E4000
public loc_5e4023
public loc_5e4030
public loc_5e403c
public loc_5e4041
public loc_5e4044
public loc_5e4062
public loc_5e4098
public loc_5e40b1
public loc_5e40b3
public loc_5e40d0
public loc_5e40f9
.text segment byte public use32 'CODE'
_sub_5E4000:
push ecx
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0738h]
test ecx, ecx
mov bl, 1
je short loc_5e4062
mov eax, dword ptr [esi + 014h]
test eax, eax
push ebp
push edi
lea ebp, [eax + 030h]
jne short loc_5e403c
lea ebp, [esi + 4]
lea edi, [esi + 4]
loc_5e4023:
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_5e4030
lea edx, [ecx + 4]
loc_5e4030:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_5e4041
add eax, 030h
jmp short loc_5e4044
loc_5e403c:
lea edi, [eax + 030h]
jmp short loc_5e4023
loc_5e4041:
lea eax, [ecx + 4]
loc_5e4044:
mov ecx, dword ptr [ebp + 4]
mov edx, dword ptr [edx + 4]
mov eax, dword ptr [eax]
push ecx
mov ecx, dword ptr [edi]
push ecx
push edx
push eax
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esi + 073Ch]
add esp, 010h
pop edi
pop ebp
loc_5e4062:
mov ecx, dword ptr [esi + 073Ch]
mov edx, ecx
push edx
mov dword ptr [esp + 0Ch], ecx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fld dword ptr [esi + 0558h]
fld dword ptr ds:[_Pi]
add esp, 4
fadd st(0), st(1)
fcomp st(2)
fnstsw ax
test ah, 5
jp short loc_5e4098
fxch st(1)
fsub dword ptr ds:[_twoPi]
jmp short loc_5e40b1
loc_5e4098:
fld dword ptr ds:[_Pi]
fsubr st(0), st(1)
fcomp st(2)
fnstsw ax
test ah, 041h
jne short loc_5e40b3
fxch st(1)
fadd dword ptr ds:[_twoPi]
loc_5e40b1:
fxch st(1)
loc_5e40b3:
fld st(0)
fsub st(0), st(2)
fld st(2)
fstp dword ptr [esi + 055Ch]
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_5e40d0
fchs
loc_5e40d0:
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
jne short loc_5e40f9
fmul dword ptr ds:[unk_858cc4]
xor bl, bl
mov al, bl
fsubp st(1), st(0)
fstp dword ptr [esi + 0558h]
fstp dword ptr [esi + 073Ch]
pop esi
pop ebx
pop ecx
ret
loc_5e40f9:
fstp st(0)
mov al, bl
fstp dword ptr [esi + 0558h]
fstp dword ptr [esi + 073Ch]
pop esi
pop ebx
pop ecx
ret
db 090h,090h,090h
.text ends
end
