.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14SurfaceInfos_c16GetAdhesionGroupEj:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CWeather8WetRoadsE:byte
extern __ftol2:near
extern _floor:near
extern _rand:near
extern fOne:byte
extern fZero:byte
extern g_surfaceInfos:byte
extern unk_858a10:byte
extern unk_858b14:byte
extern unk_858b8c:byte
extern unk_858cb0:byte
extern unk_858cc4:byte
extern unk_858ee8:byte
extern unk_871284:byte
extern unk_871310:byte
extern unk_871314:byte
extern unk_871318:byte
extern unk_87131c:byte
extern unk_871320:byte
extern unk_871324:byte
extern unk_871328:byte
extern unk_87132c:byte
public _ZN5CBike26DoBurstAndSoftGroundRatiosEv
public loc_6b69ae
public loc_6b69b2
public loc_6b69c1
public loc_6b69eb
public loc_6b6a6f
public loc_6b6a92
public loc_6b6a9e
public loc_6b6ac1
public loc_6b6aec
public loc_6b6af5
public loc_6b6af8
public loc_6b6b21
public loc_6b6b9b
public loc_6b6bbc
public loc_6b6bbe
public loc_6b6bf7
public loc_6b6c1a
public loc_6b6c23
public loc_6b6c25
public loc_6b6c2f
public loc_6b6c50
public loc_6b6caf
public loc_6b6cbe
public loc_6b6cf9
public loc_6b6d23
.text segment byte public use32 'CODE'
_ZN5CBike26DoBurstAndSoftGroundRatiosEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 018h
push ebx
push ebp
push esi
mov esi, ecx
movsx eax, word ptr [esi + 022h]
fld dword ptr [esi + 04Ch]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [esi + 014h]
add eax, 010h
push edi
xor edi, edi
fmul dword ptr [eax + 8]
mov ebp, 1
fld dword ptr [esi + 048h]
mov byte ptr [esp + 014h], 1
fmul dword ptr [eax + 4]
mov byte ptr [esp + 015h], 1
mov byte ptr [esp + 016h], 1
mov byte ptr [esp + 017h], 1
faddp st(1), st(0)
mov dword ptr [esp + 024h], ecx
fld dword ptr [esi + 044h]
xor ebx, ebx
fmul dword ptr [eax]
faddp st(1), st(0)
fabs
fstp dword ptr [esp + 01Ch]
jmp short loc_6b69b2
loc_6b69ae:
mov ecx, dword ptr [esp + 024h]
loc_6b69b2:
cmp ebx, 1
jne short loc_6b69c1
mov edi, 2
mov ebp, 3
loc_6b69c1:
mov al, byte ptr [esi + ebx*1 + 065Ch]
cmp al, 2
jne short loc_6b69eb
fld dword ptr ds:[unk_871284]
fstp dword ptr [esi + edi*4 + 0710h]
fld dword ptr ds:[unk_871284]
fstp dword ptr [esi + ebp*4 + 0710h]
jmp near ptr loc_6b6c25
loc_6b69eb:
cmp al, 1
jne near ptr loc_6b6a9e
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b14]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858a10]
call near ptr __ftol2
movzx ecx, ax
add ecx, 062h
mov dword ptr [esp + 020h], ecx
fimul dword ptr [esp + 020h]
call near ptr __ftol2
cmp eax, 064h
jge near ptr loc_6b6c25
fld dword ptr [esi + edi*4 + 0780h]
fsub dword ptr [esi + edi*4 + 0770h]
fdiv dword ptr [esi + edi*4 + 0780h]
fmul dword ptr ds:[unk_871310]
fld st(0)
fadd dword ptr [esi + edi*4 + 0710h]
fcom dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jnp short loc_6b6a6f
fstp st(0)
fld dword ptr ds:[unk_871284]
loc_6b6a6f:
fstp dword ptr [esi + edi*4 + 0710h]
fadd dword ptr [esi + ebp*4 + 0710h]
fcom dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jnp short loc_6b6a92
fstp st(0)
fld dword ptr ds:[unk_871284]
loc_6b6a92:
fstp dword ptr [esi + ebp*4 + 0710h]
jmp near ptr loc_6b6c25
loc_6b6a9e:
fld dword ptr [esi + edi*4 + 0710h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6b6ac1
mov edx, edi
imul edx, edx, 02Ch
cmp byte ptr [edx + esi*1 + 0683h], 0B2h
je short loc_6b6aec
loc_6b6ac1:
fld dword ptr [esi + ebp*4 + 0710h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6b6c2f
mov eax, ebp
imul eax, eax, 02Ch
cmp byte ptr [eax + esi*1 + 0683h], 0B2h
jne near ptr loc_6b6c2f
loc_6b6aec:
test ebx, ebx
jne short loc_6b6af5
fld dword ptr [ecx + 040h]
jmp short loc_6b6af8
loc_6b6af5:
fld dword ptr [ecx + 044h]
loc_6b6af8:
fmul dword ptr ds:[unk_858b8c]
fdivr dword ptr ds:[unk_871328]
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_87132c]
fnstsw ax
test ah, 041h
jne short loc_6b6b21
fld dword ptr [esp + 01Ch]
fdiv dword ptr ds:[unk_87132c]
fmulp st(1), st(0)
loc_6b6b21:
fld dword ptr ds:[fOne]
sub esp, 8
fdiv st(0), st(1)
fstp dword ptr [esp + 028h]
fstp st(0)
fld dword ptr [esp + 028h]
fmul dword ptr [esi + ebx*4 + 0750h]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
fsubr dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + ebx*4 + 0758h]
fadd dword ptr [esi + ebx*4 + 0750h]
fmul dword ptr [esp + 028h]
fst dword ptr [esp + 028h]
fstp qword ptr [esp]
call near ptr _floor
fsubr dword ptr [esp + 028h]
fld dword ptr [esi + ebx*4 + 0758h]
add esp, 8
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6b6b9b
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jnp short loc_6b6bbc
loc_6b6b9b:
fld dword ptr [esi + ebx*4 + 0758h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6b6c23
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_6b6c25
jmp short loc_6b6bbe
loc_6b6bbc:
fstp st(0)
loc_6b6bbe:
fld dword ptr [esi + edi*4 + 0780h]
fsub dword ptr [esi + edi*4 + 0770h]
fdiv dword ptr [esi + edi*4 + 0780h]
fmul dword ptr ds:[unk_871324]
fld dword ptr [esi + edi*4 + 0710h]
fsub st(0), st(1)
fcom dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 041h
je short loc_6b6bf7
fstp st(0)
fld dword ptr ds:[unk_858cc4]
loc_6b6bf7:
fstp dword ptr [esi + edi*4 + 0710h]
fsubr dword ptr [esi + ebp*4 + 0710h]
fcom dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 041h
je short loc_6b6c1a
fstp st(0)
fld dword ptr ds:[unk_858cc4]
loc_6b6c1a:
fstp dword ptr [esi + ebp*4 + 0710h]
jmp short loc_6b6c25
loc_6b6c23:
fstp st(0)
loc_6b6c25:
mov byte ptr [esp + edi*1 + 014h], 0
mov byte ptr [esp + ebp*1 + 014h], 0
loc_6b6c2f:
inc ebx
cmp ebx, 2
jl near ptr loc_6b69ae
xor ebp, ebp
lea edi, [esi + 0710h]
lea ebx, [esi + 0683h]
jmp short loc_6b6c50
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6b6c50:
mov al, byte ptr [esp + ebp*1 + 014h]
test al, al
je near ptr loc_6b6d23
fld dword ptr [edi]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jp near ptr loc_6b6d23
movzx ecx, byte ptr [ebx]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
jne near ptr loc_6b6d23
cmp word ptr [esi + 022h], 01B0h
je near ptr loc_6b6d23
mov eax, dword ptr [esi + 038Ch]
fld dword ptr ds:[unk_871314]
test eax, 0200000h
je short loc_6b6caf
fstp st(0)
fld dword ptr ds:[unk_87131c]
jmp short loc_6b6cbe
loc_6b6caf:
test eax, 0100000h
je short loc_6b6cbe
fstp st(0)
fld dword ptr ds:[unk_871318]
loc_6b6cbe:
fld dword ptr [esp + 01Ch]
fdiv dword ptr ds:[unk_871320]
fmul dword ptr ds:[unk_858cb0]
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[_ZN8CWeather8WetRoadsE]
fmul dword ptr ds:[unk_858cb0]
fsubp st(1), st(0)
fld dword ptr ds:[unk_858ee8]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6b6cf9
fstp st(0)
fld dword ptr ds:[unk_858ee8]
loc_6b6cf9:
fld dword ptr [edi + 070h]
fsub dword ptr [edi + 060h]
fdiv dword ptr [edi + 070h]
fmul st(0), st(1)
fmulp st(2), st(0)
fxch st(1)
fadd dword ptr [edi]
fstp st(1)
fst dword ptr [edi]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 041h
jne short loc_6b6d23
mov edx, dword ptr ds:[unk_871284]
mov dword ptr [edi], edx
loc_6b6d23:
inc ebp
add edi, 4
add ebx, 02Ch
cmp ebp, 4
jl near ptr loc_6b6c50
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h
.text ends
end
