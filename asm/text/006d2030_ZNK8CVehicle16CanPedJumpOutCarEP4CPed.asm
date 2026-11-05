.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fOne:byte
extern fZero:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c20:byte
extern unk_858c24:byte
extern unk_858c58:byte
extern unk_858ca8:byte
extern unk_863c00:byte
extern unk_871e38:byte
public _ZNK8CVehicle16CanPedJumpOutCarEP4CPed
public loc_6d2052
public loc_6d2079
public loc_6d20c7
public loc_6d20e1
public loc_6d20e7
public loc_6d20e9
public loc_6d20ef
public loc_6d21a2
public loc_6d21cd
public loc_6d21e3
.text segment byte public use32 'CODE'
_ZNK8CVehicle16CanPedJumpOutCarEP4CPed:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0590h]
cmp ecx, 9
jne short loc_6d2079
mov eax, dword ptr [esi + 0464h]
test eax, eax
je short loc_6d2052
cmp dword ptr [esp + 8], eax
jne near ptr loc_6d20e9
loc_6d2052:
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858ca8]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_6d20e1
xor al, al
pop esi
ret 4
loc_6d2079:
fld dword ptr [esi + 048h]
mov eax, dword ptr [esi + 0594h]
cmp eax, 4
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
je short loc_6d20ef
cmp eax, 3
je short loc_6d20ef
test ecx, ecx
jne short loc_6d20c7
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 5
jp short loc_6d20c7
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [esi + 03Ch]
add ecx, 0FFFFFC18h
cmp eax, ecx
ja short loc_6d20ef
loc_6d20c7:
fcom dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jnp short loc_6d20e7
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
je short loc_6d20e9
loc_6d20e1:
mov al, 1
pop esi
ret 4
loc_6d20e7:
fstp st(0)
loc_6d20e9:
xor al, al
pop esi
ret 4
loc_6d20ef:
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jp short loc_6d20e1
mov edx, dword ptr [esi]
push 0
mov ecx, esi
call dword ptr [edx + 0E4h]
test al, al
jne near ptr loc_6d21e3
fld dword ptr [esi + 050h]
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esi + 050h]
fld dword ptr [esi + 054h]
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esi + 054h]
fld dword ptr [esi + 058h]
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esi + 058h]
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871e38]
fcompp
fnstsw ax
test ah, 5
jp short loc_6d21a2
fstp st(0)
xor al, al
fld dword ptr [esi + 044h]
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esi + 044h]
fld dword ptr [esi + 048h]
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esi + 048h]
fld dword ptr [esi + 04Ch]
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esi + 04Ch]
pop esi
ret 4
loc_6d21a2:
fsqrt
fdivr dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_863c00]
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6d21cd
fstp st(0)
fld dword ptr ds:[fZero]
loc_6d21cd:
fld st(0)
fmul dword ptr [esi + 044h]
fstp dword ptr [esi + 044h]
fld st(0)
fmul dword ptr [esi + 048h]
fstp dword ptr [esi + 048h]
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esi + 04Ch]
loc_6d21e3:
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
