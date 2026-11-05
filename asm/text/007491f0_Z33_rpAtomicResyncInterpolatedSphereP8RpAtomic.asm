.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic
public loc_7492bb
public loc_7492f7
public loc_749316
public loc_74932c
.text segment byte public use32 'CODE'
_Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic:
push ecx
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [eax + 018h]
test edx, edx
je near ptr loc_74932c
push ebx
push ebp
mov bp, word ptr [eax + 052h]
push esi
push edi
mov di, word ptr [eax + 050h]
cmp di, bp
je near ptr loc_7492bb
mov ebx, dword ptr [edx + 018h]
movsx ecx, di
cmp ecx, ebx
jge near ptr loc_7492bb
movsx esi, bp
cmp esi, ebx
jge near ptr loc_7492bb
mov edx, dword ptr [edx + 05Ch]
lea edi, [ecx*8]
fld dword ptr [eax + 05Ch]
sub edi, ecx
fmul dword ptr [eax + 058h]
lea ecx, [edx + edi*4]
lea edi, [esi*8]
sub edi, esi
fld dword ptr [edx + edi*4 + 010h]
lea edx, [edx + edi*4]
fsub dword ptr [ecx + 010h]
fmul st(0), st(1)
fadd dword ptr [ecx + 010h]
fstp dword ptr [eax + 028h]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fstp dword ptr [eax + 01Ch]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
fstp dword ptr [eax + 020h]
fld dword ptr [edx + 0Ch]
fsub dword ptr [ecx + 0Ch]
fstp dword ptr [eax + 024h]
fld dword ptr [eax + 01Ch]
fmul st(0), st(1)
fst dword ptr [eax + 01Ch]
fld dword ptr [eax + 020h]
fmul st(0), st(2)
fst dword ptr [esp + 018h]
fstp dword ptr [eax + 020h]
fld dword ptr [eax + 024h]
fmul st(0), st(2)
fst dword ptr [esp + 010h]
fstp dword ptr [eax + 024h]
fld dword ptr [ecx + 4]
fadd st(0), st(1)
fstp dword ptr [eax + 01Ch]
fstp st(0)
fstp st(0)
fld dword ptr [ecx + 8]
fadd dword ptr [esp + 018h]
fstp dword ptr [eax + 020h]
fld dword ptr [ecx + 0Ch]
fadd dword ptr [esp + 010h]
fstp dword ptr [eax + 024h]
jmp short loc_749316
loc_7492bb:
mov esi, dword ptr [edx + 018h]
movsx ecx, di
cmp ecx, esi
jge short loc_7492f7
movsx edi, bp
cmp edi, esi
jge short loc_7492f7
lea esi, [ecx*8]
sub esi, ecx
mov ecx, dword ptr [edx + 05Ch]
lea edx, [ecx + esi*4 + 4]
lea ecx, [eax + 01Ch]
mov esi, dword ptr [edx]
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov esi, dword ptr [edx + 8]
mov dword ptr [ecx + 8], esi
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ecx + 0Ch], edx
jmp short loc_749316
loc_7492f7:
mov ecx, dword ptr [edx + 05Ch]
lea edx, [eax + 01Ch]
add ecx, 4
mov esi, dword ptr [ecx]
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov esi, dword ptr [ecx + 8]
mov dword ptr [edx + 8], esi
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ecx
loc_749316:
mov edx, dword ptr [eax + 04Ch]
pop edi
and edx, 0FFFFFFFDh
pop esi
mov dword ptr [eax + 04Ch], edx
mov cl, byte ptr [eax + 3]
or cl, 1
pop ebp
mov byte ptr [eax + 3], cl
pop ebx
loc_74932c:
pop ecx
ret
db 090h,090h
.text ends
end
