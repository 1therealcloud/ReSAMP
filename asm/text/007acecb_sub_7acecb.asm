.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7acecb
public loc_7acede
public loc_7acee1
public loc_7acef5
public loc_7acf09
public loc_7acf52
.text segment byte public use32 'CODE'
sub_7acecb:
push ebp
mov ebp, esp
sub esp, 044h
mov eax, dword ptr [ebp + 8]
cmp eax, dword ptr [ebp + 0Ch]
je short loc_7acede
cmp eax, dword ptr [ebp + 010h]
jne short loc_7acee1
loc_7acede:
lea eax, [ebp - 044h]
loc_7acee1:
push ebx
push esi
mov dword ptr [ebp - 4], eax
push edi
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp + 010h]
mov edi, 0FFFFFFFCh
loc_7acef5:
mov esi, 0FFFFFFFCh
lea ebx, [eax + edi*4 + 010h]
fld dword ptr [ecx]
fld dword ptr [ecx + 4]
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 0Ch]
loc_7acf09:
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
fstp dword ptr [ebx]
lea ebx, [ebx + 010h]
inc esi
jne short loc_7acf09
ffree st(3)
ffree st(2)
ffree st(1)
ffree st(0)
lea ecx, [ecx + 010h]
inc edi
jne short loc_7acef5
mov esi, dword ptr [ebp - 4]
mov eax, dword ptr [ebp + 8]
cmp esi, eax
je short loc_7acf52
push 010h
pop ecx
mov edi, eax
rep movsd
loc_7acf52:
pop edi
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
