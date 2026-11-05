.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN18CPtrNodeDoubleLinkdlEPv:near
extern _ZN18CPtrNodeDoubleLinknwEj:near
extern _ZN6CCover11m_NumPointsE:byte
extern _ZN6CCover13AddCoverPointEiP7CEntityP7CVectorah:near
extern _ZN6CCover26m_ListOfProcessedBuildingsE:byte
extern _ZN6CCover30FindCoverPointsForThisBuildingEP9CBuilding:near
extern _ZN6CCover9m_aPointsE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CReplay4ModeE:byte
extern _ZN8CPtrList14IsMemberOfListEPv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern __ftol2:near
extern _floor:near
extern sub_5a1b60:near
extern sub_698740:near
extern sub_699230:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b4c:byte
extern unk_858c20:byte
extern unk_858c58:byte
extern unk_858ca4:byte
extern unk_858ef0:byte
extern unk_858fe8:byte
public _ZN6CCover6UpdateEv
public loc_699800
public loc_699819
public loc_699850
public loc_699871
public loc_699884
public loc_699892
public loc_6998d3
public loc_6998d7
public loc_69994d
public loc_699997
public loc_6999a7
public loc_6999d0
public loc_699a17
public loc_699a61
public loc_699a71
public loc_699a87
public loc_699ab4
public loc_699ac1
public loc_699ace
public loc_699ad7
public loc_699add
public loc_699b99
public loc_699b9b
public loc_699be5
public loc_699be7
public loc_699c34
public loc_699c38
public loc_699c7c
public loc_699c92
public loc_699c9b
public loc_699cb0
public loc_699cb4
public loc_699cd0
public loc_699ce4
public loc_699cf0
public loc_699d07
public loc_699d2f
public loc_699d36
public loc_699d3d
public loc_699d46
public loc_699d63
public loc_699d7b
public loc_699d7d
public loc_699d9a
public loc_699d9f
.text segment byte public use32 'CODE'
_ZN6CCover6UpdateEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 028h
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
push ebx
push ebp
push esi
push edi
je near ptr loc_699d9f
mov esi, offset _ZN6CCover9m_aPointsE
nop
loc_699800:
movsx eax, byte ptr [esi]
dec eax
je short loc_699850
dec eax
je short loc_699819
dec eax
jne near ptr loc_699892
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_699892
jmp short loc_699884
loc_699819:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_699884
fld dword ptr [eax + 04Ch]
fld dword ptr [eax + 048h]
fld dword ptr [eax + 044h]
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
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne short loc_699892
jmp short loc_699884
loc_699850:
mov edi, dword ptr [esi + 010h]
test edi, edi
je short loc_699884
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_699871
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_699871:
mov ecx, dword ptr [edi + 014h]
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 5
jp short loc_699892
loc_699884:
mov eax, dword ptr ds:[_ZN6CCover11m_NumPointsE]
dec eax
mov byte ptr [esi], 0
mov dword ptr ds:[_ZN6CCover11m_NumPointsE], eax
loc_699892:
add esi, 01Ch
cmp esi, offset _ZN6CCover26m_ListOfProcessedBuildingsE
jl near ptr loc_699800
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov eax, ecx
and eax, 01Fh
cmp eax, 01Ah
jne near ptr loc_6999a7
mov eax, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov ebp, dword ptr [eax + 8]
test ebp, ebp
mov dword ptr [esp + 018h], eax
je near ptr loc_699d9f
mov ebx, ebp
imul ebx, ebx, 0A18h
jmp short loc_6998d7
loc_6998d3:
mov eax, dword ptr [esp + 018h]
loc_6998d7:
mov edx, dword ptr [eax + 4]
mov al, byte ptr [edx + ebp*1 - 1]
dec ebp
sub ebx, 0A18h
test al, al
js near ptr loc_699997
mov eax, dword ptr [esp + 018h]
mov esi, dword ptr [eax]
add esi, ebx
je near ptr loc_699997
mov eax, dword ptr [esi + 0590h]
test eax, eax
jne near ptr loc_699997
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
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
fcomp dword ptr ds:[unk_858b4c]
fnstsw ax
test ah, 5
jp short loc_699997
test byte ptr [esi + 042Eh], 4
je short loc_699997
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edi, [eax + 030h]
jne short loc_69994d
lea edi, [esi + 4]
loc_69994d:
lea ecx, [esp + 02Ch]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax]
fsub dword ptr [edi]
add esp, 8
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp short loc_699997
push 0FFh
push 0
push 0
push esi
push 2
call near ptr _ZN6CCover13AddCoverPointEiP7CEntityP7CVectorah
add esp, 014h
loc_699997:
test ebp, ebp
jne near ptr loc_6998d3
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
loc_6999a7:
cmp eax, 01Ch
jne near ptr loc_699a71
mov eax, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov ebx, dword ptr [eax + 8]
test ebx, ebx
mov dword ptr [esp + 020h], eax
je near ptr loc_699d9f
mov ebp, ebx
imul ebp, ebp, 019Ch
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6999d0:
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [eax + 4]
mov cl, byte ptr [ebx + edx*1 - 1]
dec ebx
sub ebp, 019Ch
test cl, cl
js short loc_699a61
mov esi, dword ptr [eax]
add esi, ebp
je short loc_699a61
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[unk_858ef0]
fnstsw ax
test ah, 041h
jne short loc_699a61
mov ecx, esi
call near ptr sub_5a1b60
test al, al
je short loc_699a61
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edi, [eax + 030h]
jne short loc_699a17
lea edi, [esi + 4]
loc_699a17:
lea ecx, [esp + 02Ch]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax]
fsub dword ptr [edi]
add esp, 8
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp short loc_699a61
push 0FFh
push 0
push 0
push esi
push 1
call near ptr _ZN6CCover13AddCoverPointEiP7CEntityP7CVectorah
add esp, 014h
loc_699a61:
test ebx, ebx
jne near ptr loc_6999d0
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
loc_699a71:
and ecx, 7
cmp cl, 5
jne near ptr loc_699d9f
mov esi, dword ptr ds:[_ZN6CCover26m_ListOfProcessedBuildingsE]
test esi, esi
je short loc_699add
loc_699a87:
mov edi, dword ptr [esi]
mov ebx, dword ptr [esi + 4]
push edi
call near ptr sub_699230
add esp, 4
test al, al
jne short loc_699ad7
push edi
call near ptr sub_698740
mov eax, dword ptr ds:[_ZN6CCover26m_ListOfProcessedBuildingsE]
add esp, 4
cmp eax, esi
jne short loc_699ab4
mov edx, dword ptr [esi + 4]
mov dword ptr ds:[_ZN6CCover26m_ListOfProcessedBuildingsE], edx
loc_699ab4:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_699ac1
mov ecx, dword ptr [esi + 4]
mov dword ptr [eax + 4], ecx
loc_699ac1:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_699ace
mov edx, dword ptr [esi + 8]
mov dword ptr [eax + 8], edx
loc_699ace:
push esi
call near ptr _ZN18CPtrNodeDoubleLinkdlEPv
add esp, 4
loc_699ad7:
test ebx, ebx
mov esi, ebx
jne short loc_699a87
loc_699add:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
jne near ptr loc_699d9f
lea eax, [esp + 02Ch]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax]
fsub dword ptr ds:[unk_858ca4]
lea ecx, [esp + 034h]
push -1
push ecx
fstp dword ptr [esp + 030h]
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 4]
lea edx, [esp + 03Ch]
fsub dword ptr ds:[unk_858ca4]
push -1
push edx
fstp dword ptr [esp + 02Ch]
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax]
lea eax, [esp + 044h]
fadd dword ptr ds:[unk_858ca4]
push -1
push eax
fstp dword ptr [esp + 044h]
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 4]
add esp, 018h
fadd dword ptr ds:[unk_858ca4]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_699b99
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebx, eax
jmp short loc_699b9b
loc_699b99:
xor ebx, ebx
loc_699b9b:
fld dword ptr [esp + 014h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 024h], ebx
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_699be5
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, eax
jmp short loc_699be7
loc_699be5:
xor esi, esi
loc_699be7:
fld dword ptr [esp + 024h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov edi, 077h
cmp eax, edi
jge short loc_699c34
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 014h], eax
jmp short loc_699c38
loc_699c34:
mov dword ptr [esp + 014h], edi
loc_699c38:
fld dword ptr [esp + 028h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, edi
jge short loc_699c7c
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov edi, eax
loc_699c7c:
mov dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
db 066h,081h,0FAh,0FFh,0FFh ; cmp dx, 0xffff
mov dword ptr [esp + 020h], edi
jae short loc_699c92
inc dx
jmp short loc_699c9b
loc_699c92:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov dx, 1
loc_699c9b:
cmp esi, edi
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], dx
mov dword ptr [esp + 018h], esi
jg near ptr loc_699d9f
jmp short loc_699cb4
loc_699cb0:
mov ebx, dword ptr [esp + 01Ch]
loc_699cb4:
cmp ebx, dword ptr [esp + 014h]
jg near ptr loc_699d46
mov esi, dword ptr [esp + 018h]
xor ecx, ecx
test esi, esi
setle cl
dec ecx
and ecx, esi
mov ebp, ecx
mov edi, edi
loc_699cd0:
xor ecx, ecx
test ebx, ebx
setle cl
dec ecx
and ecx, ebx
cmp ecx, 077h
jl short loc_699ce4
mov ecx, 077h
loc_699ce4:
mov eax, ebp
cmp eax, 077h
jl short loc_699cf0
mov eax, 077h
loc_699cf0:
imul eax, eax, 078h
add eax, ecx
mov edi, dword ptr [eax*8 + _ZN6CWorld11ms_aSectorsE]
test edi, edi
lea eax, [eax*8 + _ZN6CWorld11ms_aSectorsE]
je short loc_699d3d
loc_699d07:
mov esi, dword ptr [edi]
cmp word ptr [esi + 02Ch], dx
je short loc_699d36
push esi
mov word ptr [esi + 02Ch], dx
call near ptr sub_699230
add esp, 4
test al, al
je short loc_699d2f
push esi
mov ecx, offset _ZN6CCover26m_ListOfProcessedBuildingsE
call near ptr _ZN8CPtrList14IsMemberOfListEPv
test al, al
je short loc_699d63
loc_699d2f:
mov dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
loc_699d36:
mov edi, dword ptr [edi + 4]
test edi, edi
jne short loc_699d07
loc_699d3d:
mov eax, dword ptr [esp + 014h]
inc ebx
cmp ebx, eax
jle short loc_699cd0
loc_699d46:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 020h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 018h], eax
jle near ptr loc_699cb0
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
loc_699d63:
push esi
call near ptr _ZN6CCover30FindCoverPointsForThisBuildingEP9CBuilding
push 0Ch
call near ptr _ZN18CPtrNodeDoubleLinknwEj
add esp, 8
test eax, eax
je short loc_699d7b
mov dword ptr [eax], esi
jmp short loc_699d7d
loc_699d7b:
xor eax, eax
loc_699d7d:
mov dword ptr [eax + 8], 0
mov edx, dword ptr ds:[_ZN6CCover26m_ListOfProcessedBuildingsE]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr ds:[_ZN6CCover26m_ListOfProcessedBuildingsE]
test ecx, ecx
je short loc_699d9a
mov dword ptr [ecx + 8], eax
loc_699d9a:
mov dword ptr ds:[_ZN6CCover26m_ListOfProcessedBuildingsE], eax
loc_699d9f:
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
