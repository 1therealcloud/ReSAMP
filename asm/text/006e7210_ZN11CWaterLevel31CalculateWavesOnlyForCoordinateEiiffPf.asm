.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CWaterManager__WaveLevel:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern unk_858c54:byte
extern unk_85a778:byte
extern unk_871ff8:byte
extern unk_871ffc:byte
extern unk_872000:byte
extern unk_872008:byte
extern unk_87200c:byte
extern unk_872010:byte
extern unk_872014:byte
extern unk_872018:byte
extern unk_87201c:byte
extern unk_872020:byte
extern unk_8d38c8:byte
extern unk_8d38e8:byte
extern unk_bb3e00:byte
extern unk_c228a4:byte
public _ZN11CWaterLevel31CalculateWavesOnlyForCoordinateEiiffPf
public loc_6e721e
public loc_6e722c
public loc_6e7289
public loc_6e72f4
public loc_6e7361
.text segment byte public use32 'CODE'
_ZN11CWaterLevel31CalculateWavesOnlyForCoordinateEiiffPf:
mov eax, dword ptr [esp + 4]
test eax, eax
jge short loc_6e721e
neg eax
mov dword ptr [esp + 4], eax
loc_6e721e:
mov ecx, dword ptr [esp + 8]
test ecx, ecx
jge short loc_6e722c
neg ecx
mov dword ptr [esp + 8], ecx
loc_6e722c:
cdq
sub eax, edx
push esi
mov esi, eax
mov eax, ecx
mov ecx, dword ptr ds:[unk_c228a4]
cdq
sub eax, edx
sar eax, 1
sar esi, 1
and eax, 7
and esi, 7
xor edx, edx
fld dword ptr [esi*4 + unk_8d38c8]
fmul dword ptr [eax*4 + unk_8d38e8]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, ecx
mov ecx, 01388h
div ecx
fmul dword ptr ds:[CWaterManager__WaveLevel]
fild dword ptr [esp + 8]
fild dword ptr [esp + 0Ch]
fstp dword ptr [esp + 8]
test edx, edx
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
jge short loc_6e7289
fadd dword ptr ds:[unk_858c54]
loc_6e7289:
fmul dword ptr ds:[unk_872020]
fld dword ptr [esp + 8]
fadd st(0), st(2)
fmul dword ptr ds:[unk_87201c]
faddp st(1), st(0)
fmul dword ptr ds:[unk_85a778]
call near ptr __ftol2
mov esi, dword ptr [esp + 018h]
and eax, 0FFh
fld dword ptr [eax*4 + unk_bb3e00]
mov ecx, 0DACh
fmul dword ptr ds:[unk_871ff8]
fmul st(0), st(2)
fmul dword ptr [esp + 010h]
fadd dword ptr [esi]
fst dword ptr [esp + 0Ch]
fstp dword ptr [esi]
mov edx, dword ptr ds:[unk_c228a4]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, edx
xor edx, edx
div ecx
test edx, edx
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
jge short loc_6e72f4
fadd dword ptr ds:[unk_858c54]
loc_6e72f4:
fmul dword ptr ds:[unk_872018]
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_872014]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr ds:[unk_872010]
faddp st(1), st(0)
fmul dword ptr ds:[unk_85a778]
call near ptr __ftol2
and eax, 0FFh
fld dword ptr [eax*4 + unk_bb3e00]
mov ecx, 0BB8h
fmul dword ptr ds:[unk_871ffc]
fmul st(0), st(1)
fmul dword ptr [esp + 014h]
fadd dword ptr [esp + 0Ch]
fst dword ptr [esi]
mov edx, dword ptr ds:[unk_c228a4]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, edx
xor edx, edx
div ecx
test edx, edx
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
jge short loc_6e7361
fadd dword ptr ds:[unk_858c54]
loc_6e7361:
fmul dword ptr ds:[unk_87200c]
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_872008]
faddp st(1), st(0)
fmul dword ptr ds:[unk_85a778]
call near ptr __ftol2
and eax, 0FFh
fld dword ptr [eax*4 + unk_bb3e00]
fmul dword ptr ds:[unk_872000]
fmul st(0), st(2)
fmul dword ptr [esp + 014h]
fadd st(0), st(1)
fstp dword ptr [esi]
pop esi
fstp st(0)
fstp st(0)
ret
.text ends
end
