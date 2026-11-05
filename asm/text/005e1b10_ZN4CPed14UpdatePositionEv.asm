.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Add:near
extern CVector__MagnitudeSqr:near
extern CVector__Scale:near
extern CVector__Scale_0:near
extern _CSurfaceData__isSteepSl:near
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN7CReplay4ModeE:byte
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern _ZNK16CPedIntelligence14GetTaskJetPackEv:near
extern _vectorOpPlus:near
extern dummy_406D70:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_surfaceInfos:byte
extern sub_44e480:near
extern unk_858b38:byte
extern unk_858c58:byte
extern unk_858f44:byte
extern unk_863244:byte
extern unk_86c28c:byte
extern unk_86c304:byte
public _ZN4CPed14UpdatePositionEv
public loc_5e1b6a
public loc_5e1b89
public loc_5e1b96
public loc_5e1bc1
public loc_5e1bc8
public loc_5e1c15
public loc_5e1c18
public loc_5e1c46
public loc_5e1c49
public loc_5e1ce1
public loc_5e1d1c
public loc_5e1d73
public loc_5e1db7
public loc_5e1e4c
public loc_5e1e68
public loc_5e1e6a
public loc_5e1e97
public loc_5e1ed7
public loc_5e1f07
public loc_5e1f0b
public loc_5e1f0f
public loc_5e1f1d
public loc_5e1f30
public loc_5e1f6d
public loc_5e1f81
public loc_5e1f83
public loc_5e1f85
public loc_5e1f99
.text segment byte public use32 'CODE'
_ZN4CPed14UpdatePositionEv:
mov al, byte ptr ds:[_ZN7CReplay4ModeE]
sub esp, 04Ch
cmp al, 1
push esi
push edi
mov esi, ecx
je near ptr loc_5e1f99
test byte ptr [esi + 046Ch], 1
jne short loc_5e1b96
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
jne short loc_5e1b6a
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence14GetTaskJetPackEv
test eax, eax
jne short loc_5e1b6a
mov eax, dword ptr [esi + 047Ch]
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
je near ptr loc_5e1f99
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 06Ch
jne near ptr loc_5e1f99
loc_5e1b6a:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
mov eax, dword ptr [esi + 0558h]
mov dword ptr [esp + 8], eax
je short loc_5e1b89
mov edx, eax
push edx
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
pop edi
pop esi
add esp, 04Ch
ret
loc_5e1b89:
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 010h], eax
pop edi
pop esi
add esp, 04Ch
ret
loc_5e1b96:
mov eax, dword ptr [esi + 0FCh]
test eax, eax
jne near ptr loc_5e1f99
mov ecx, dword ptr [esi + 0558h]
mov dword ptr [esp + 8], ecx
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_5e1bc1
mov edx, dword ptr [esp + 8]
push edx
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_5e1bc8
loc_5e1bc1:
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 010h], eax
loc_5e1bc8:
mov edi, dword ptr [esi + 0568h]
test edi, edi
je near ptr loc_5e1d73
mov eax, dword ptr [esi + 0598h]
test eax, eax
je near ptr loc_5e1ce1
cmp eax, 1
je near ptr loc_5e1ce1
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 2
jne near ptr loc_5e1ce1
cmp dword ptr [edi + 0590h], 5
jne near ptr loc_5e1ce1
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5e1c15
add eax, 030h
jmp short loc_5e1c18
loc_5e1c15:
lea eax, [esi + 4]
loc_5e1c18:
mov edx, dword ptr [eax]
mov dword ptr [esp + 018h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 020h], edx
fld dword ptr [esp + 020h]
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 020h]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5e1c46
add eax, 030h
jmp short loc_5e1c49
loc_5e1c46:
lea eax, [edi + 4]
loc_5e1c49:
push eax
lea ecx, [esp + 01Ch]
call near ptr dummy_406D70
lea eax, [edi + 044h]
push eax
lea ecx, [esp + 01Ch]
push ecx
add edi, 050h
lea edx, [esp + 02Ch]
push edi
push edx
call near ptr _Z12CrossProductRK7CVectorS1_
add esp, 0Ch
push eax
lea eax, [esp + 038h]
push eax
call near ptr CVector__Add
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
add esp, 0Ch
push ecx
mov ecx, dword ptr [esi + 0568h]
mov dword ptr [esp + 014h], edx
lea edx, [esp + 01Ch]
push edx
add ecx, 050h
mov dword ptr [esp + 01Ch], eax
call near ptr CVector__MagnitudeSqr
fmul dword ptr ds:[fMinusOne]
push ecx
lea eax, [esp + 048h]
fstp dword ptr [esp]
push eax
call near ptr CVector__Scale
add esp, 0Ch
push eax
lea ecx, [esp + 050h]
push ecx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 010h]
call near ptr _vectorOpPlus
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 04Ch], edx
jmp short loc_5e1d1c
loc_5e1ce1:
sub esp, 0Ch
lea eax, [esi + 056Ch]
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 054h]
push ecx
mov ecx, edi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
loc_5e1d1c:
fld dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 0568h]
fadd dword ptr [esi + 0550h]
fsub dword ptr [esi + 044h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fadd dword ptr [esi + 0554h]
fsub dword ptr [esi + 048h]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [eax + 058h]
fadd dword ptr [esi + 0558h]
fstp dword ptr [esi + 0558h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [eax + 058h]
fadd dword ptr [esi + 055Ch]
fstp dword ptr [esi + 055Ch]
jmp near ptr loc_5e1e6a
loc_5e1d73:
movzx eax, byte ptr [esi + 0BAh]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isSteepSl
test al, al
je near ptr loc_5e1e4c
fld dword ptr [esi + 0578h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5e1db7
fld dword ptr [esi + 057Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_5e1e4c
loc_5e1db7:
mov ecx, dword ptr [esi + 0578h]
fld dword ptr [esi + 057Ch]
mov dword ptr [esp + 0Ch], ecx
fstp dword ptr [esp + 010h]
lea ecx, [esp + 0Ch]
call near ptr sub_44e480
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esi + 044h], 0
mov dword ptr [esi + 048h], 0
mov dword ptr [esi + 04Ch], 0BA83126Fh
fadd dword ptr [esi + 0550h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr [esi + 0554h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5e1e68
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fsubr dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fmul dword ptr [esp + 010h]
fsubr dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
jmp short loc_5e1e6a
loc_5e1e4c:
fld dword ptr [esi + 0550h]
fsub dword ptr [esi + 044h]
fstp dword ptr [esp + 018h]
fld dword ptr [esi + 0554h]
fsub dword ptr [esi + 048h]
fstp dword ptr [esp + 01Ch]
jmp short loc_5e1e6a
loc_5e1e68:
fstp st(0)
loc_5e1e6a:
mov eax, dword ptr [esi + 0568h]
test eax, eax
je near ptr loc_5e1f30
mov ecx, dword ptr [eax + 0FCh]
test ecx, ecx
jne near ptr loc_5e1f30
mov ecx, dword ptr [eax + 040h]
test cl, 4
je short loc_5e1e97
test cl, 8
je near ptr loc_5e1f30
loc_5e1e97:
fld dword ptr [esp + 01Ch]
mov dl, byte ptr [eax + 036h]
fmul dword ptr [esp + 01Ch]
and dl, 7
cmp dl, 2
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fsqrt
fst dword ptr [esp + 0Ch]
fst dword ptr [esp + 8]
jne short loc_5e1f0f
cmp dword ptr [esi + 0530h], 036h
jne short loc_5e1ed7
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858f44]
jmp short loc_5e1f1d
loc_5e1ed7:
mov edi, dword ptr [eax + 0590h]
cmp edi, 9
jne short loc_5e1f0b
lea ecx, [eax + 044h]
fstp st(0)
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_863244]
fnstsw ax
test ah, 041h
jne short loc_5e1f07
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_86c304]
jmp short loc_5e1f1d
loc_5e1f07:
fld dword ptr [esp + 0Ch]
loc_5e1f0b:
test edi, edi
jne short loc_5e1f1d
loc_5e1f0f:
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858c58]
loc_5e1f1d:
fld dword ptr [esp + 8]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5e1f83
fdiv dword ptr [esp + 8]
jmp short loc_5e1f6d
loc_5e1f30:
test dword ptr [esi + 0474h], 0100000h
je short loc_5e1f85
test eax, eax
jne short loc_5e1f85
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fsqrt
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_86c28c]
fld st(1)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5e1f81
fdivrp st(1), st(0)
loc_5e1f6d:
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
jmp short loc_5e1f85
loc_5e1f81:
fstp st(0)
loc_5e1f83:
fstp st(0)
loc_5e1f85:
fld dword ptr [esp + 018h]
fadd dword ptr [esi + 044h]
fstp dword ptr [esi + 044h]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esi + 048h]
fstp dword ptr [esi + 048h]
loc_5e1f99:
pop edi
pop esi
add esp, 04Ch
ret
db 090h
.text ends
end
