.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CShadows17aPermanentShadowsE:byte
extern unk_858c84:byte
extern unk_c4ac3c:byte
extern unk_c4ac40:byte
extern unk_c4ac44:byte
extern unk_c4ac48:byte
extern unk_c4ac4c:byte
extern unk_c4ac50:byte
extern unk_c4ac54:byte
extern unk_c4ac58:byte
extern unk_c4ac5c:byte
extern unk_c4ac60:byte
extern unk_c4ac62:byte
extern unk_c4ac63:byte
extern unk_c4ac64:byte
extern unk_c4ac65:byte
extern unk_c4ac9a:byte
extern unk_c4b71a:byte
public _ZN8CShadows18AddPermanentShadowEhP9RwTextureP7CVectorffffshhhfjf
public loc_706f70
public loc_706fc3
public loc_706fc6
public loc_706fcb
public loc_706fd0
public loc_706fd5
public loc_706fda
public loc_706fdf
public loc_706fe2
public loc_706feb
public loc_706ff8
public loc_707045
public loc_707093
public loc_7070e3
public loc_707140
public loc_70719d
public loc_7071fa
public loc_707257
public loc_7072b4
public loc_7072d2
public loc_707381
.text segment byte public use32 'CODE'
_ZN8CShadows18AddPermanentShadowEhP9RwTextureP7CVectorffffshhhfjf:
push esi
push edi
xor edi, edi
mov eax, offset unk_c4ac9a
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_706f70:
mov cl, byte ptr [eax - 038h]
test cl, cl
je short loc_706fe2
cmp byte ptr [eax], 0
je short loc_706fc3
mov cl, byte ptr [eax + 038h]
test cl, cl
je short loc_706fc6
mov cl, byte ptr [eax + 070h]
test cl, cl
je short loc_706fcb
mov cl, byte ptr [eax + 0A8h]
test cl, cl
je short loc_706fd0
mov cl, byte ptr [eax + 0E0h]
test cl, cl
je short loc_706fd5
mov cl, byte ptr [eax + 0118h]
test cl, cl
je short loc_706fda
mov cl, byte ptr [eax + 0150h]
test cl, cl
je short loc_706fdf
add eax, 01C0h
add edi, 8
cmp eax, offset unk_c4b71a
jl short loc_706f70
jmp short loc_706feb
loc_706fc3:
inc edi
jmp short loc_706fe2
loc_706fc6:
add edi, 2
jmp short loc_706fe2
loc_706fcb:
add edi, 3
jmp short loc_706fe2
loc_706fd0:
add edi, 4
jmp short loc_706fe2
loc_706fd5:
add edi, 5
jmp short loc_706fe2
loc_706fda:
add edi, 6
jmp short loc_706fe2
loc_706fdf:
add edi, 7
loc_706fe2:
cmp edi, 030h
jl near ptr loc_7072d2
loc_706feb:
or ecx, 0FFFFFFFFh
mov esi, 2
mov edx, offset unk_c4ac3c
loc_706ff8:
fld dword ptr [edx + 4]
fld dword ptr [edx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_707045
fld dword ptr [edx + 0Ch]
fld dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_707045
mov eax, dword ptr [edx + 018h]
cmp eax, ecx
jae short loc_707045
lea edi, [esi - 2]
mov ecx, eax
loc_707045:
fld dword ptr [edx + 038h]
fld dword ptr [edx + 03Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_707093
fld dword ptr [edx + 040h]
fld dword ptr [edx + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_707093
mov eax, dword ptr [edx + 050h]
cmp eax, ecx
jae short loc_707093
lea edi, [esi - 1]
mov ecx, eax
loc_707093:
fld dword ptr [edx + 070h]
fld dword ptr [edx + 074h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_7070e3
fld dword ptr [edx + 078h]
fld dword ptr [edx + 07Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_7070e3
mov eax, dword ptr [edx + 088h]
cmp eax, ecx
jae short loc_7070e3
mov edi, esi
mov ecx, eax
loc_7070e3:
fld dword ptr [edx + 0A8h]
fld dword ptr [edx + 0ACh]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_707140
fld dword ptr [edx + 0B0h]
fld dword ptr [edx + 0B4h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_707140
mov eax, dword ptr [edx + 0C0h]
cmp eax, ecx
jae short loc_707140
lea edi, [esi + 1]
mov ecx, eax
loc_707140:
fld dword ptr [edx + 0E0h]
fld dword ptr [edx + 0E4h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_70719d
fld dword ptr [edx + 0E8h]
fld dword ptr [edx + 0ECh]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_70719d
mov eax, dword ptr [edx + 0F8h]
cmp eax, ecx
jae short loc_70719d
lea edi, [esi + 2]
mov ecx, eax
loc_70719d:
fld dword ptr [edx + 0118h]
fld dword ptr [edx + 011Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_7071fa
fld dword ptr [edx + 0120h]
fld dword ptr [edx + 0124h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_7071fa
mov eax, dword ptr [edx + 0130h]
cmp eax, ecx
jae short loc_7071fa
lea edi, [esi + 3]
mov ecx, eax
loc_7071fa:
fld dword ptr [edx + 0150h]
fld dword ptr [edx + 0154h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_707257
fld dword ptr [edx + 0158h]
fld dword ptr [edx + 015Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_707257
mov eax, dword ptr [edx + 0168h]
cmp eax, ecx
jae short loc_707257
lea edi, [esi + 4]
mov ecx, eax
loc_707257:
fld dword ptr [edx + 0188h]
fld dword ptr [edx + 018Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_7072b4
fld dword ptr [edx + 0190h]
fld dword ptr [edx + 0194h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_7072b4
mov eax, dword ptr [edx + 01A0h]
cmp eax, ecx
jae short loc_7072b4
lea edi, [esi + 5]
mov ecx, eax
loc_7072b4:
add esi, 8
lea eax, [esi - 2]
add edx, 01C0h
cmp eax, 030h
jl near ptr loc_706ff8
cmp edi, 030h
jge near ptr loc_707381
loc_7072d2:
mov edx, dword ptr [esp + 010h]
mov cl, byte ptr [esp + 0Ch]
mov eax, edi
imul eax, eax, 038h
mov byte ptr [eax + unk_c4ac62], cl
mov dword ptr [eax + unk_c4ac5c], edx
mov edx, dword ptr [esp + 014h]
mov esi, dword ptr [edx]
lea ecx, [eax + _ZN8CShadows17aPermanentShadowsE]
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax + unk_c4ac3c], ecx
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax + unk_c4ac40], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax + unk_c4ac44], ecx
mov cx, word ptr [esp + 028h]
mov dword ptr [eax + unk_c4ac48], edx
mov dl, byte ptr [esp + 02Ch]
mov word ptr [eax + unk_c4ac60], cx
mov cl, byte ptr [esp + 030h]
mov byte ptr [eax + unk_c4ac63], dl
mov dl, byte ptr [esp + 034h]
mov byte ptr [eax + unk_c4ac64], cl
mov ecx, dword ptr [esp + 038h]
mov byte ptr [eax + unk_c4ac65], dl
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [eax + unk_c4ac4c], ecx
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax + unk_c4ac58], edx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [eax + unk_c4ac50], ecx
mov dword ptr [eax + unk_c4ac54], edx
loc_707381:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
