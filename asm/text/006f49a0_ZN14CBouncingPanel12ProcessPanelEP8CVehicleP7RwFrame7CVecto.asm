.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z11Multiply3x3RK7CVectorRK7CMatrix:near
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern __CIpow:near
extern _eh_handler_6f49a0:near
extern fMinusOne:byte
extern unk_8d3954:byte
extern unk_8d3958:byte
extern unk_8d395c:byte
extern unk_8d3960:byte
extern unk_8d3964:byte
public _ZN14CBouncingPanel12ProcessPanelEP8CVehicleP7RwFrame7CVectorS4_ff
public loc_6f4ac3
public loc_6f4ac7
public loc_6f4ae2
public loc_6f4af3
public loc_6f4afc
public loc_6f4b1a
public loc_6f4b2b
public loc_6f4b39
public loc_6f4b5a
public loc_6f4b5e
public loc_6f4b85
public loc_6f4b96
public loc_6f4ba4
public loc_6f4ba8
public loc_6f4bd3
public loc_6f4bf4
public loc_6f4bf8
public loc_6f4c13
public loc_6f4c24
public loc_6f4c44
public loc_6f4c48
public loc_6f4c63
public loc_6f4c74
public loc_6f4c7d
public loc_6f4d0d
public loc_6f4d74
public loc_6f4dd3
public loc_6f4e3a
public loc_6f4e50
public loc_6f4e64
.text segment byte public use32 'CODE'
_ZN14CBouncingPanel12ProcessPanelEP8CVehicleP7RwFrame7CVectorS4_ff:
push -1
push offset _eh_handler_6f49a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 07Ch
mov eax, dword ptr [esp + 090h]
push esi
push edi
push 0
add eax, 010h
mov esi, ecx
push eax
lea ecx, [esp + 044h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov edi, dword ptr [esp + 094h]
mov eax, dword ptr [edi + 014h]
lea ecx, [esp + 06Ch]
push ecx
push eax
lea edx, [esp + 020h]
push edx
mov dword ptr [esp + 098h], 0
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 028h]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [eax + 4], edx
lea edx, [esp + 030h]
mov dword ptr [eax + 8], ecx
push edx
mov ecx, edi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 0ACh]
push ecx
lea edx, [esp + 038h]
push edx
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esp + 0B0h]
fadd dword ptr [eax + 8]
mov edi, dword ptr [edi + 014h]
fld dword ptr [esp + 0ACh]
push edi
fadd dword ptr [eax + 4]
lea ecx, [esp + 040h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 0ACh]
fadd dword ptr [eax]
lea eax, [esp + 01Ch]
push eax
push ecx
fstp dword ptr [esp + 048h]
fsubr dword ptr [esp + 044h]
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 020h]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 048h]
fstp dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
call near ptr _Z11Multiply3x3RK7CVectorRK7CMatrix
mov edx, dword ptr [eax]
mov dword ptr [esp + 024h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 028h], ecx
mov cx, word ptr [esi + 2]
mov edx, dword ptr [eax + 8]
add esp, 018h
test cx, cx
mov dword ptr [esp + 014h], edx
jne near ptr loc_6f4b39
fld dword ptr ds:[unk_8d395c]
fchs
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_6f4ac3
fld st(0)
jmp short loc_6f4ac7
loc_6f4ac3:
fld dword ptr [esp + 014h]
loc_6f4ac7:
fld dword ptr ds:[unk_8d395c]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_6f4ae2
fstp st(0)
fld dword ptr ds:[unk_8d395c]
jmp short loc_6f4af3
loc_6f4ae2:
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
je short loc_6f4af3
fstp st(0)
fld dword ptr [esp + 014h]
loc_6f4af3:
fmul dword ptr [esi + 4]
fadd dword ptr [esi + 018h]
fstp dword ptr [esi + 018h]
loc_6f4afc:
fld dword ptr ds:[unk_8d395c]
fchs
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne near ptr loc_6f4ba4
fld st(0)
jmp near ptr loc_6f4ba8
loc_6f4b1a:
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
je short loc_6f4b2b
fstp st(0)
fld dword ptr [esp + 010h]
loc_6f4b2b:
fmul dword ptr [esi + 4]
fadd dword ptr [esi + 01Ch]
fstp dword ptr [esi + 01Ch]
jmp near ptr loc_6f4c7d
loc_6f4b39:
cmp cx, 1
jne near ptr loc_6f4bd3
fld dword ptr ds:[unk_8d395c]
fchs
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_6f4b5a
fld st(0)
jmp short loc_6f4b5e
loc_6f4b5a:
fld dword ptr [esp + 014h]
loc_6f4b5e:
fld dword ptr ds:[unk_8d395c]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_6f4b85
fstp st(0)
fld dword ptr ds:[unk_8d395c]
fmul dword ptr [esi + 4]
fadd dword ptr [esi + 014h]
fstp dword ptr [esi + 014h]
jmp near ptr loc_6f4afc
loc_6f4b85:
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
je short loc_6f4b96
fstp st(0)
fld dword ptr [esp + 014h]
loc_6f4b96:
fmul dword ptr [esi + 4]
fadd dword ptr [esi + 014h]
fstp dword ptr [esi + 014h]
jmp near ptr loc_6f4afc
loc_6f4ba4:
fld dword ptr [esp + 010h]
loc_6f4ba8:
fld dword ptr ds:[unk_8d395c]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp near ptr loc_6f4b1a
fstp st(0)
fld dword ptr ds:[unk_8d395c]
fmul dword ptr [esi + 4]
fadd dword ptr [esi + 01Ch]
fstp dword ptr [esi + 01Ch]
jmp near ptr loc_6f4c7d
loc_6f4bd3:
cmp cx, 2
jne near ptr loc_6f4c7d
fld dword ptr ds:[unk_8d395c]
fchs
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_6f4bf4
fld st(0)
jmp short loc_6f4bf8
loc_6f4bf4:
fld dword ptr [esp + 010h]
loc_6f4bf8:
fld dword ptr ds:[unk_8d395c]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_6f4c13
fstp st(0)
fld dword ptr ds:[unk_8d395c]
jmp short loc_6f4c24
loc_6f4c13:
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
je short loc_6f4c24
fstp st(0)
fld dword ptr [esp + 010h]
loc_6f4c24:
fmul dword ptr [esi + 4]
fadd dword ptr [esi + 014h]
fstp dword ptr [esi + 014h]
fld dword ptr ds:[unk_8d395c]
fchs
fcom dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_6f4c44
fld st(0)
jmp short loc_6f4c48
loc_6f4c44:
fld dword ptr [esp + 0Ch]
loc_6f4c48:
fld dword ptr ds:[unk_8d395c]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_6f4c63
fstp st(0)
fld dword ptr ds:[unk_8d395c]
jmp short loc_6f4c74
loc_6f4c63:
fcom dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
je short loc_6f4c74
fstp st(0)
fld dword ptr [esp + 0Ch]
loc_6f4c74:
fmul dword ptr [esi + 4]
fadd dword ptr [esi + 018h]
fstp dword ptr [esi + 018h]
loc_6f4c7d:
fld dword ptr [esp + 0B4h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 041h
jne short loc_6f4d0d
fld dword ptr [esp + 0B8h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 041h
jne short loc_6f4d0d
fld dword ptr [esp + 0B4h]
fmul dword ptr [esi + 010h]
fld dword ptr [esp + 0B4h]
fmul dword ptr [esi + 0Ch]
fld dword ptr [esp + 0B4h]
fmul dword ptr [esi + 8]
fstp dword ptr [esp + 030h]
fxch st(1)
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 8]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [esp + 030h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [esi + 014h]
fsub st(0), st(1)
fstp dword ptr [esi + 014h]
fstp st(0)
fld dword ptr [esi + 018h]
fsub st(0), st(1)
fstp dword ptr [esi + 018h]
fstp st(0)
fld dword ptr [esi + 01Ch]
fsub dword ptr [esp + 8]
fstp dword ptr [esi + 01Ch]
fld dword ptr [esp + 0B8h]
jmp near ptr loc_6f4dd3
loc_6f4d0d:
cmp cx, 2
jne short loc_6f4d74
fld dword ptr ds:[unk_8d3964]
fmul dword ptr [esi + 010h]
fld dword ptr ds:[unk_8d3964]
fmul dword ptr [esi + 0Ch]
fld dword ptr ds:[unk_8d3964]
fmul dword ptr [esi + 8]
fstp dword ptr [esp + 030h]
fxch st(1)
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 8]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [esp + 030h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [esi + 014h]
fsub st(0), st(1)
fstp dword ptr [esi + 014h]
fstp st(0)
fld dword ptr [esi + 018h]
fsub st(0), st(1)
fstp dword ptr [esi + 018h]
fstp st(0)
fld dword ptr [esi + 01Ch]
fsub dword ptr [esp + 8]
fstp dword ptr [esi + 01Ch]
fld dword ptr ds:[unk_8d3960]
jmp short loc_6f4dd3
loc_6f4d74:
fld dword ptr ds:[unk_8d3958]
fmul dword ptr [esi + 010h]
fld dword ptr ds:[unk_8d3958]
fmul dword ptr [esi + 0Ch]
fld dword ptr ds:[unk_8d3958]
fmul dword ptr [esi + 8]
fstp dword ptr [esp + 030h]
fxch st(1)
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 8]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [esp + 030h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [esi + 014h]
fsub st(0), st(1)
fstp dword ptr [esi + 014h]
fstp st(0)
fld dword ptr [esi + 018h]
fsub st(0), st(1)
fstp dword ptr [esi + 018h]
fstp st(0)
fld dword ptr [esi + 01Ch]
fsub dword ptr [esp + 8]
fstp dword ptr [esi + 01Ch]
fld dword ptr ds:[unk_8d3954]
loc_6f4dd3:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld st(0)
fmul dword ptr [esi + 014h]
fstp dword ptr [esi + 014h]
fld st(0)
fmul dword ptr [esi + 018h]
fstp dword ptr [esi + 018h]
fmul dword ptr [esi + 01Ch]
fstp dword ptr [esi + 01Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 01Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 018h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 014h]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
fadd dword ptr [esi + 0Ch]
fstp dword ptr [esi + 0Ch]
fadd dword ptr [esi + 010h]
fstp dword ptr [esi + 010h]
mov ax, word ptr [esi + 2]
test ax, ax
jne short loc_6f4e3a
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 044h], ecx
jmp short loc_6f4e64
loc_6f4e3a:
db 066h,03Dh,01h,00h ; cmp ax, 1
jne short loc_6f4e50
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [esi + 8]
mov dword ptr [esp + 04Ch], edx
mov dword ptr [esp + 054h], eax
jmp short loc_6f4e64
loc_6f4e50:
db 066h,03Dh,02h,00h ; cmp ax, 2
jne short loc_6f4e64
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 060h], ecx
mov dword ptr [esp + 05Ch], edx
loc_6f4e64:
lea ecx, [esp + 03Ch]
call near ptr _ZNK7CMatrix8UpdateRWEv
lea ecx, [esp + 03Ch]
mov dword ptr [esp + 08Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 084h]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 088h
ret 028h
db 090h,090h,090h,090h,090h,090h
.text ends
end
