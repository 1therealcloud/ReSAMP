.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858b8c:byte
extern unk_858c54:byte
extern unk_858c84:byte
extern unk_858ca0:byte
extern unk_859ef8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f99c:byte
extern unk_b6f9a0:byte
extern unk_b6f9a4:byte
extern unk_b6f9ac:byte
extern unk_b6f9b0:byte
extern unk_b6f9b4:byte
extern unk_b6f9bc:byte
extern unk_b6f9c0:byte
extern unk_b6f9c4:byte
extern unk_c7c748:byte
extern unk_c7c754:byte
extern unk_c7c760:byte
extern unk_c7c764:byte
extern unk_c7c768:byte
extern unk_c7c76c:byte
extern unk_c7c770:byte
extern unk_c7c78c:byte
extern unk_c7ca4c:byte
public CBulletTraces__AddTrace
public loc_723760
public loc_723768
public loc_72376e
public loc_723776
public loc_72377e
public loc_723789
public loc_723794
public loc_72379f
public loc_7237aa
public loc_7237d0
public loc_7237df
public loc_7237f6
public loc_723805
public loc_723809
public loc_723810
public loc_723870
public loc_723873
public loc_723878
public loc_72387d
public loc_723882
public loc_723887
public loc_72388c
public loc_72388f
public loc_7238f7
public loc_723908
public loc_723942
public loc_723984
public loc_7239c0
public loc_7239fc
public loc_723a3b
public loc_723a40
public loc_723aa1
public loc_723ab4
public loc_723acb
public loc_723b56
public loc_723b66
public loc_723b8d
public loc_723ba2
public loc_723bb3
public loc_723bc3
public loc_723bea
public loc_723bff
public loc_723c01
.text segment byte public use32 'CODE'
CBulletTraces__AddTrace:
sub esp, 01Ch
xor ecx, ecx
mov eax, offset unk_c7c78c
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_723760:
mov dl, byte ptr [eax - 02Ch]
test dl, dl
je short loc_723768
inc ecx
loc_723768:
cmp byte ptr [eax], 0
je short loc_72376e
inc ecx
loc_72376e:
mov dl, byte ptr [eax + 02Ch]
test dl, dl
je short loc_723776
inc ecx
loc_723776:
mov dl, byte ptr [eax + 058h]
test dl, dl
je short loc_72377e
inc ecx
loc_72377e:
mov dl, byte ptr [eax + 084h]
test dl, dl
je short loc_723789
inc ecx
loc_723789:
mov dl, byte ptr [eax + 0B0h]
test dl, dl
je short loc_723794
inc ecx
loc_723794:
mov dl, byte ptr [eax + 0DCh]
test dl, dl
je short loc_72379f
inc ecx
loc_72379f:
mov dl, byte ptr [eax + 0108h]
test dl, dl
je short loc_7237aa
inc ecx
loc_7237aa:
add eax, 0160h
cmp eax, offset unk_c7ca4c
jl short loc_723760
cmp ecx, 0Ah
push ebp
push esi
push edi
jl short loc_7237df
mov eax, dword ptr [esp + 038h]
fild dword ptr [esp + 038h]
test eax, eax
jge short loc_7237d0
fadd dword ptr ds:[unk_858c54]
loc_7237d0:
fmul dword ptr ds:[unk_858c84]
call near ptr __ftol2
mov ebp, eax
jmp short loc_723809
loc_7237df:
cmp ecx, 5
jl short loc_723805
mov ecx, dword ptr [esp + 038h]
fild dword ptr [esp + 038h]
test ecx, ecx
jge short loc_7237f6
fadd dword ptr ds:[unk_858c54]
loc_7237f6:
fmul dword ptr ds:[unk_858b8c]
call near ptr __ftol2
mov ebp, eax
jmp short loc_723809
loc_723805:
mov ebp, dword ptr [esp + 038h]
loc_723809:
xor esi, esi
mov ecx, offset unk_c7c78c
loc_723810:
mov al, byte ptr [ecx - 02Ch]
test al, al
mov edi, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 02Ch]
je short loc_72388f
cmp byte ptr [ecx], 0
je short loc_723870
mov al, byte ptr [ecx + 02Ch]
test al, al
je short loc_723873
mov al, byte ptr [ecx + 058h]
test al, al
je short loc_723878
mov al, byte ptr [ecx + 084h]
test al, al
je short loc_72387d
mov al, byte ptr [ecx + 0B0h]
test al, al
je short loc_723882
mov al, byte ptr [ecx + 0DCh]
test al, al
je short loc_723887
mov al, byte ptr [ecx + 0108h]
test al, al
je short loc_72388c
add ecx, 0160h
add esi, 8
cmp ecx, offset unk_c7ca4c
jl short loc_723810
jmp near ptr loc_7238f7
loc_723870:
inc esi
jmp short loc_72388f
loc_723873:
add esi, 2
jmp short loc_72388f
loc_723878:
add esi, 3
jmp short loc_72388f
loc_72387d:
add esi, 4
jmp short loc_72388f
loc_723882:
add esi, 5
jmp short loc_72388f
loc_723887:
add esi, 6
jmp short loc_72388f
loc_72388c:
add esi, 7
loc_72388f:
cmp esi, 010h
jge short loc_7238f7
mov ecx, esi
imul ecx, ecx, 02Ch
push ebx
mov esi, edx
mov ebx, dword ptr [esi]
lea eax, [ecx + unk_c7c748]
mov dword ptr [eax], ebx
mov ebx, dword ptr [esi + 4]
mov dword ptr [eax + 4], ebx
mov esi, dword ptr [esi + 8]
mov dword ptr [eax + 8], esi
mov esi, edi
mov ebx, dword ptr [esi]
lea eax, [ecx + unk_c7c754]
mov dword ptr [eax], ebx
mov ebx, dword ptr [esi + 4]
mov dword ptr [eax + 4], ebx
mov esi, dword ptr [esi + 8]
mov dword ptr [eax + 8], esi
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + unk_c7c764], eax
mov al, byte ptr [esp + 040h]
mov byte ptr [ecx + unk_c7c770], al
mov eax, dword ptr [esp + 038h]
mov byte ptr [ecx + unk_c7c760], 1
mov dword ptr [ecx + unk_c7c76c], eax
mov dword ptr [ecx + unk_c7c768], ebp
pop ebx
loc_7238f7:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_723908
mov ecx, offset unk_b6f02c
loc_723908:
test eax, eax
fld dword ptr [edx]
fsub dword ptr [ecx]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
lea ecx, [eax + 030h]
fmul dword ptr ds:[unk_b6f9a4]
fxch st(1)
fmul dword ptr ds:[unk_b6f9a0]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr ds:[unk_b6f99c]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
jne short loc_723942
mov ecx, offset unk_b6f02c
loc_723942:
test eax, eax
fld dword ptr [edx]
fsub dword ptr [ecx]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
lea ecx, [eax + 030h]
fld dword ptr ds:[unk_b6f9bc]
fmul st(0), st(3)
fld dword ptr ds:[unk_b6f9c4]
fmul st(0), st(2)
faddp st(1), st(0)
fld dword ptr ds:[unk_b6f9c0]
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + 020h]
fstp st(0)
fstp st(0)
fstp st(0)
jne short loc_723984
mov ecx, offset unk_b6f02c
loc_723984:
test eax, eax
fld dword ptr [edx]
fsub dword ptr [ecx]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
lea ecx, [eax + 030h]
fld dword ptr ds:[unk_b6f9ac]
fmulp st(3), st(0)
fld dword ptr ds:[unk_b6f9b4]
fmul st(0), st(1)
faddp st(3), st(0)
fld dword ptr ds:[unk_b6f9b0]
fmul st(0), st(2)
faddp st(3), st(0)
fstp st(0)
fstp st(0)
jne short loc_7239c0
mov ecx, offset unk_b6f02c
loc_7239c0:
test eax, eax
fld dword ptr [edi]
fsub dword ptr [ecx]
fld dword ptr [edi + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [edi + 8]
fsub dword ptr [ecx + 8]
lea ecx, [eax + 030h]
fxch st(1)
fmul dword ptr ds:[unk_b6f9a0]
fxch st(1)
fmul dword ptr ds:[unk_b6f9a4]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr ds:[unk_b6f99c]
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
jne short loc_7239fc
mov ecx, offset unk_b6f02c
loc_7239fc:
test eax, eax
fld dword ptr [edi]
fsub dword ptr [ecx]
fld dword ptr [edi + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [edi + 8]
fsub dword ptr [ecx + 8]
fld dword ptr ds:[unk_b6f9c4]
fmul st(0), st(1)
fld dword ptr ds:[unk_b6f9c0]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr ds:[unk_b6f9bc]
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 014h]
fstp st(0)
fstp st(0)
fstp st(0)
je short loc_723a3b
add eax, 030h
jmp short loc_723a40
loc_723a3b:
mov eax, offset unk_b6f02c
loc_723a40:
fld dword ptr [edi]
fsub dword ptr [eax]
fld dword ptr [edi + 4]
fsub dword ptr [eax + 4]
fld dword ptr [edi + 8]
pop edi
fsub dword ptr [eax + 8]
pop esi
fld dword ptr ds:[unk_b6f9b4]
fmul st(0), st(1)
pop ebp
fld dword ptr ds:[unk_b6f9b0]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr ds:[unk_b6f9ac]
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 0Ch]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_723c01
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_723aa1
fchs
loc_723aa1:
fld st(1)
fcomp dword ptr ds:[fZero]
fld st(1)
fnstsw ax
test ah, 5
jp short loc_723ab4
fchs
loc_723ab4:
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_723acb
fchs
loc_723acb:
fadd st(0), st(1)
fdivp st(2), st(0)
fstp st(0)
fld dword ptr [esp + 4]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 8]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 8]
fmul st(0), st(1)
fld dword ptr [esp + 8]
fmul st(0), st(2)
fstp dword ptr [esp + 8]
fadd dword ptr [esp + 010h]
fstp st(1)
fld dword ptr [esp + 8]
fadd dword ptr [esp + 014h]
fld st(0)
fmulp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fst dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp near ptr loc_723bff
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b8c]
fnstsw ax
fsubr dword ptr ds:[fOne]
test ah, 5
fcom dword ptr ds:[fZero]
fnstsw ax
jp short loc_723ba2
test ah, 044h
jp short loc_723b56
fstp st(0)
mov dword ptr [esp + 024h], 0C2C80000h
jmp short loc_723b66
loc_723b56:
fldlg2
fxch st(1)
fyl2x
fmul dword ptr ds:[g_blendDist_]
fstp dword ptr [esp + 024h]
loc_723b66:
fcomp qword ptr ds:[unk_859ef8]
push 03F800000h
fnstsw ax
test ah, 041h
jne short loc_723b8d
mov ecx, dword ptr [esp + 028h]
push ecx
push 01Eh
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
add esp, 01Ch
ret
loc_723b8d:
mov edx, dword ptr [esp + 028h]
push edx
push 01Dh
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
add esp, 01Ch
ret
loc_723ba2:
test ah, 044h
jp short loc_723bb3
fstp st(0)
mov dword ptr [esp + 024h], 0C2C80000h
jmp short loc_723bc3
loc_723bb3:
fldlg2
fxch st(1)
fyl2x
fmul dword ptr ds:[g_blendDist_]
fstp dword ptr [esp + 024h]
loc_723bc3:
fcomp qword ptr ds:[unk_859ef8]
push 03F800000h
fnstsw ax
test ah, 041h
jne short loc_723bea
mov eax, dword ptr [esp + 028h]
push eax
push 01Ch
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
add esp, 01Ch
ret
loc_723bea:
mov ecx, dword ptr [esp + 028h]
push ecx
push 01Bh
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
add esp, 01Ch
ret
loc_723bff:
fstp st(0)
loc_723c01:
fstp st(0)
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
