.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN8CAESound11SetPositionE7CVector
public loc_4ef8bf
public loc_4ef8c4
public loc_4ef911
public loc_4ef963
public loc_4ef968
public loc_4ef9ad
public loc_4ef9cf
public loc_4ef9d4
.text segment byte public use32 'CODE'
_ZN8CAESound11SetPositionE7CVector:
mov eax, dword ptr [ecx + 03Ch]
test eax, eax
push esi
push edi
jne near ptr loc_4ef911
mov edx, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 014h]
lea eax, [ecx + 030h]
mov edi, eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [edi], eax
mov dword ptr [edi + 4], edx
mov dword ptr [edi + 8], esi
lea edi, [ecx + 024h]
mov dword ptr [edi], eax
mov dword ptr [edi + 4], edx
mov dword ptr [edi + 8], esi
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_4ef8bf
add eax, 030h
jmp short loc_4ef8c4
loc_4ef8bf:
mov eax, offset unk_b6f02c
loc_4ef8c4:
fld dword ptr [esp + 0Ch]
pop edi
fsub dword ptr [eax]
pop esi
fld dword ptr [esp + 8]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 0Ch]
fsub dword ptr [eax + 8]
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
fst dword ptr [ecx + 048h]
fstp dword ptr [ecx + 04Ch]
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov dword ptr [ecx + 03Ch], edx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edx, eax
mov dword ptr [ecx + 040h], eax
mov dword ptr [ecx + 044h], edx
ret 0Ch
loc_4ef911:
cmp dword ptr ds:[_ZN6CTimer14m_FrameCounterE], eax
lea eax, [ecx + 024h]
je near ptr loc_4ef9ad
mov esi, eax
mov edi, dword ptr [esi]
lea edx, [ecx + 030h]
mov dword ptr [edx], edi
mov edi, dword ptr [esi + 4]
mov esi, dword ptr [esi + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], esi
mov edx, dword ptr [ecx + 048h]
mov dword ptr [ecx + 04Ch], edx
mov edx, dword ptr [ecx + 040h]
mov dword ptr [ecx + 044h], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 8], edx
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_4ef963
add eax, 030h
jmp short loc_4ef968
loc_4ef963:
mov eax, offset unk_b6f02c
loc_4ef968:
fld dword ptr [esp + 0Ch]
pop edi
fsub dword ptr [eax]
pop esi
fld dword ptr [esp + 8]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 0Ch]
fsub dword ptr [eax + 8]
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
fstp dword ptr [ecx + 048h]
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov dword ptr [ecx + 03Ch], eax
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 040h], edx
ret 0Ch
loc_4ef9ad:
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 8], edx
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_4ef9cf
add eax, 030h
jmp short loc_4ef9d4
loc_4ef9cf:
mov eax, offset unk_b6f02c
loc_4ef9d4:
fld dword ptr [esp + 0Ch]
pop edi
fsub dword ptr [eax]
pop esi
fld dword ptr [esp + 8]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 0Ch]
fsub dword ptr [eax + 8]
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
fstp dword ptr [ecx + 048h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 040h], eax
ret 0Ch
.text ends
end
