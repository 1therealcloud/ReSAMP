.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14SurfaceInfos_c16GetAdhesionGroupEj:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern g_surfaceInfos:byte
extern unk_858c24:byte
extern unk_871284:byte
extern unk_871320:byte
extern unk_871330:byte
extern unk_8d34ac:byte
public _ZN5CBike22DoSoftGroundResistanceERj
public loc_6b6d74
public loc_6b6d9e
public loc_6b6dc8
public loc_6b6dfa
public loc_6b6e88
public loc_6b6ed1
public loc_6b6f2c
public loc_6b6f49
public loc_6b6f64
public loc_6b6f7f
public loc_6b6fa2
public loc_6b703d
.text segment byte public use32 'CODE'
_ZN5CBike22DoSoftGroundResistanceERj:
sub esp, 018h
push esi
mov esi, ecx
fld dword ptr [esi + 0710h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jp short loc_6b6d74
movzx eax, byte ptr [esi + 0683h]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
je near ptr loc_6b6dfa
loc_6b6d74:
fld dword ptr [esi + 0714h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jp short loc_6b6d9e
movzx ecx, byte ptr [esi + 06AFh]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
je short loc_6b6dfa
loc_6b6d9e:
fld dword ptr [esi + 0718h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jp short loc_6b6dc8
movzx edx, byte ptr [esi + 06DBh]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
je short loc_6b6dfa
loc_6b6dc8:
fld dword ptr [esi + 071Ch]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jp near ptr loc_6b6f2c
movzx eax, byte ptr [esi + 0707h]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
jne near ptr loc_6b6f2c
loc_6b6dfa:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 028h]
fld dword ptr [esi + 048h]
fmul dword ptr [eax + 024h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fld st(0)
fmul dword ptr [eax + 020h]
fstp dword ptr [esp + 4]
fld st(0)
fmul dword ptr [eax + 024h]
fstp dword ptr [esp + 8]
fmul dword ptr [eax + 028h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 044h]
fsub dword ptr [esp + 4]
fld dword ptr [esi + 048h]
fsub dword ptr [esp + 8]
fld dword ptr [esi + 04Ch]
fsub dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne short loc_6b6ed1
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr ds:[unk_871320]
fmul dword ptr ds:[unk_871320]
fcompp
fnstsw ax
test ah, 041h
jne short loc_6b6e88
mov eax, dword ptr [esp + 020h]
add dword ptr [eax], 4
loc_6b6e88:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [eax + 018h]
fld st(1)
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fld st(0)
fmul dword ptr [eax + 010h]
fstp dword ptr [esp + 010h]
fld st(0)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 014h]
fmul dword ptr [eax + 018h]
fxch st(2)
fsub dword ptr [esp + 010h]
fxch st(2)
fxch st(1)
fsub dword ptr [esp + 014h]
fxch st(1)
fld dword ptr [esp + 0Ch]
fsub st(0), st(1)
fstp dword ptr [esp + 0Ch]
fstp st(0)
loc_6b6ed1:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
sub esp, 0Ch
fmul dword ptr [esi + 08Ch]
mov ecx, esp
fmul dword ptr ds:[unk_871330]
fchs
fst dword ptr [esp + 02Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx], edx
fmul dword ptr [esp + 02Ch]
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 020h]
fstp st(0)
mov dword ptr [ecx + 4], eax
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 02Ch]
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
pop esi
add esp, 018h
ret 4
loc_6b6f2c:
fld dword ptr [esi + 0710h]
mov cl, 0B2h
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jp short loc_6b6f49
cmp byte ptr [esi + 0683h], cl
je short loc_6b6fa2
loc_6b6f49:
fld dword ptr [esi + 0714h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jp short loc_6b6f64
cmp byte ptr [esi + 06AFh], cl
je short loc_6b6fa2
loc_6b6f64:
fld dword ptr [esi + 0718h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jp short loc_6b6f7f
cmp byte ptr [esi + 06DBh], cl
je short loc_6b6fa2
loc_6b6f7f:
fld dword ptr [esi + 071Ch]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jp near ptr loc_6b703d
cmp byte ptr [esi + 0707h], cl
jne near ptr loc_6b703d
loc_6b6fa2:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 028h]
sub esp, 0Ch
fld dword ptr [esi + 048h]
fmul dword ptr [eax + 024h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fld st(0)
fmul dword ptr [eax + 020h]
fld st(1)
fmul dword ptr [eax + 024h]
fstp dword ptr [esp + 020h]
fxch st(1)
fmul dword ptr [eax + 028h]
mov eax, esp
fstp dword ptr [esp + 024h]
fsubr dword ptr [esi + 044h]
fld dword ptr [esi + 048h]
fsub dword ptr [esp + 020h]
fld dword ptr [esi + 04Ch]
fsub dword ptr [esp + 024h]
fstp dword ptr [esp + 018h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 08Ch]
fmul dword ptr ds:[unk_8d34ac]
fchs
fstp dword ptr [esp + 02Ch]
fxch st(1)
fmul dword ptr [esp + 02Ch]
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax], ecx
fmul dword ptr [esp + 02Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
mov edx, dword ptr [esp + 020h]
fmul dword ptr [esp + 02Ch]
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_6b703d:
pop esi
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
