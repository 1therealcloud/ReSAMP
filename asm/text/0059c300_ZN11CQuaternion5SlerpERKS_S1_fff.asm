.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern fOne:byte
extern fZero:byte
extern unk_858fe4:byte
public _ZN11CQuaternion5SlerpERKS_S1_fff
public loc_59c32e
public loc_59c373
public loc_59c395
.text segment byte public use32 'CODE'
_ZN11CQuaternion5SlerpERKS_S1_fff:
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_59c32e
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], eax
ret 014h
loc_59c32e:
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[unk_858fe4]
fnstsw ax
test ah, 041h
jne short loc_59c373
fld dword ptr ds:[_Pi]
fsub dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 014h]
fmul dword ptr [esp + 0Ch]
fsin
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 014h]
fsin
fmul dword ptr [esp + 010h]
fchs
jmp short loc_59c395
loc_59c373:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 014h]
fmul dword ptr [esp + 0Ch]
fsin
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 014h]
fsin
fmul dword ptr [esp + 010h]
loc_59c395:
mov eax, dword ptr [esp + 4]
fld st(1)
fmul dword ptr [eax]
mov edx, dword ptr [esp + 8]
fld st(1)
fmul dword ptr [edx]
faddp st(1), st(0)
fstp dword ptr [ecx]
fld st(0)
fmul dword ptr [edx + 4]
fld st(2)
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fstp dword ptr [ecx + 4]
fld st(0)
fmul dword ptr [edx + 8]
fld st(2)
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fstp dword ptr [ecx + 8]
fmul dword ptr [edx + 0Ch]
fxch st(1)
fmul dword ptr [eax + 0Ch]
faddp st(1), st(0)
fstp dword ptr [ecx + 0Ch]
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
