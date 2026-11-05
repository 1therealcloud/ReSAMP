.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern dummy_617C10:near
extern dummy_617E50:near
extern dummy_633C40:near
extern fOne:byte
extern g_ikChainMan:byte
extern sub_618170:near
extern unk_858b38:byte
extern unk_858c4c:byte
public CTask_86DB48__m1C
public loc_633cbf
public loc_633d03
public loc_633d2b
public loc_633d48
public loc_633d50
public loc_633d75
public loc_633d93
public loc_633db3
public loc_633ddc
.text segment byte public use32 'CODE'
CTask_86DB48__m1C:
push ecx
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push esi
fmul dword ptr ds:[unk_858b38]
push edi
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov esi, ecx
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
mov dword ptr [esp + 8], eax
jne short loc_633d2b
mov al, byte ptr [esi + 040h]
test al, al
je short loc_633cbf
mov eax, dword ptr [esi + 028h]
test eax, eax
je near ptr loc_633d48
loc_633cbf:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 024h]
test al, al
je short loc_633d48
mov eax, dword ptr [esi + 8]
cmp eax, -1
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jne short loc_633d03
mov edx, dword ptr [esi + 0Ch]
mov dword ptr [esi + 048h], eax
mov eax, dword ptr [esi + 044h]
add edx, ecx
mov ecx, dword ptr [esi + 010h]
push eax
mov dword ptr [esi + 04Ch], 03F800000h
mov dword ptr [esi + 050h], edx
call near ptr dummy_617C10
pop edi
xor al, al
pop esi
pop ecx
ret 4
loc_633d03:
mov edx, dword ptr [esi + 0Ch]
add eax, ecx
mov dword ptr [esi + 048h], eax
mov eax, dword ptr [esi + 044h]
add edx, ecx
mov ecx, dword ptr [esi + 010h]
push eax
mov dword ptr [esi + 04Ch], 03F800000h
mov dword ptr [esi + 050h], edx
call near ptr dummy_617C10
pop edi
xor al, al
pop esi
pop ecx
ret 4
loc_633d2b:
cmp dword ptr [esi + 8], -1
je short loc_633d50
cmp edi, dword ptr [esi + 048h]
jle short loc_633d50
push ecx
mov ecx, offset g_ikChainMan
call near ptr sub_618170
mov dword ptr [esi + 010h], 0
loc_633d48:
pop edi
mov al, 1
pop esi
pop ecx
ret 4
loc_633d50:
mov al, byte ptr [esi + 040h]
test al, al
je short loc_633d75
mov eax, dword ptr [esi + 028h]
test eax, eax
jne short loc_633d75
push 0
mov byte ptr [esi + 040h], 0
call near ptr dummy_617E50
push 0FAh
mov ecx, esi
call near ptr dummy_633C40
loc_633d75:
cmp dword ptr [esi + 8], -1
je short loc_633d93
mov eax, dword ptr [esi + 048h]
mov edx, dword ptr [esi + 0Ch]
mov ecx, eax
sub ecx, edx
cmp edi, ecx
jl short loc_633d93
mov dword ptr [esi + 04Ch], 0
mov dword ptr [esi + 050h], eax
loc_633d93:
mov eax, dword ptr [esi + 050h]
cmp edi, eax
jle short loc_633db3
mov edx, dword ptr [esi + 04Ch]
mov ecx, dword ptr [esi + 010h]
mov eax, edx
push eax
mov dword ptr [esi + 044h], edx
call near ptr dummy_617C10
pop edi
xor al, al
pop esi
pop ecx
ret 4
loc_633db3:
mov edx, dword ptr [esp + 8]
fild dword ptr [esp + 8]
sub eax, edx
sub eax, edi
mov dword ptr [esp + 010h], eax
fidiv dword ptr [esp + 010h]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_633ddc
fstp st(0)
fld dword ptr ds:[fOne]
loc_633ddc:
fld dword ptr [esi + 04Ch]
mov ecx, dword ptr [esi + 010h]
fsub dword ptr [esi + 044h]
fmul st(0), st(1)
fadd dword ptr [esi + 044h]
fstp dword ptr [esi + 044h]
mov eax, dword ptr [esi + 044h]
push eax
fstp st(0)
call near ptr dummy_617C10
pop edi
xor al, al
pop esi
pop ecx
ret 4
.text ends
end
