.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7acde8
public loc_7ace0e
public loc_7ace23
public loc_7ace5e
public loc_7ace6c
public loc_7ace7a
public loc_7ace8a
public loc_7acec4
.text segment byte public use32 'CODE'
sub_7acde8:
push ebp
mov ebp, esp
sub esp, 040h
mov eax, dword ptr [ebp + 8]
push ebx
push esi
mov esi, dword ptr [ebp + 010h]
cmp esi, eax
push edi
jne short loc_7ace6c
cmp dword ptr [ebp + 0Ch], eax
je short loc_7ace5e
mov ebx, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp + 010h]
mov edi, 0FFFFFFFCh
loc_7ace0e:
mov esi, 0FFFFFFF0h
fld dword ptr [edx + edi*4 + 010h]
fld dword ptr [edx + edi*4 + 020h]
fld dword ptr [edx + edi*4 + 030h]
fld dword ptr [edx + edi*4 + 040h]
loc_7ace23:
fld st(3)
fmul dword ptr [ecx + esi*4 + 040h]
fld st(3)
fmul dword ptr [ecx + esi*4 + 044h]
fld st(3)
fmul dword ptr [ecx + esi*4 + 048h]
fld st(3)
fmul dword ptr [ecx + esi*4 + 04Ch]
fxch st(3)
faddp st(1), st(0)
fxch st(2)
faddp st(1), st(0)
faddp st(1), st(0)
fstp dword ptr [ebx + esi*4 + 040h]
add esi, 4
jne short loc_7ace23
ffree st(3)
ffree st(2)
ffree st(1)
ffree st(0)
lea ebx, [ebx + 4]
inc edi
jne short loc_7ace0e
jmp short loc_7acec4
loc_7ace5e:
push 010h
pop ecx
lea edi, [ebp - 040h]
rep movsd
lea ecx, [ebp - 040h]
mov dword ptr [ebp + 010h], ecx
loc_7ace6c:
mov ebx, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp + 010h]
mov edi, 0FFFFFFFCh
loc_7ace7a:
mov esi, 0FFFFFFFCh
fld dword ptr [ecx]
fld dword ptr [ecx + 4]
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 0Ch]
loc_7ace8a:
fld st(3)
fmul dword ptr [edx + esi*4 + 010h]
fld st(3)
fmul dword ptr [edx + esi*4 + 020h]
fld st(3)
fmul dword ptr [edx + esi*4 + 030h]
fld st(3)
fmul dword ptr [edx + esi*4 + 040h]
fxch st(3)
faddp st(1), st(0)
fxch st(2)
faddp st(1), st(0)
faddp st(1), st(0)
fstp dword ptr [ebx + esi*4 + 010h]
inc esi
jne short loc_7ace8a
ffree st(3)
ffree st(2)
ffree st(1)
ffree st(0)
lea ecx, [ecx + 010h]
lea ebx, [ebx + 010h]
inc edi
jne short loc_7ace7a
loc_7acec4:
pop edi
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
