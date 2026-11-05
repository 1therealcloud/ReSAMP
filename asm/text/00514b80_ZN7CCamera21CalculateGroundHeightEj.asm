.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern fZero:byte
extern g_blendDist_:byte
extern unk_858bb0:byte
extern unk_b70028:byte
extern unk_b7002c:byte
extern unk_b70030:byte
extern unk_b70034:byte
extern unk_b70038:byte
extern unk_b7003c:byte
extern unk_b70040:byte
public _ZN7CCamera21CalculateGroundHeightEj
public loc_514bb4
public loc_514bc0
public loc_514bc3
public loc_514c26
public loc_514c7c
public loc_514cc5
public loc_514cd3
public loc_514cdd
public loc_514cfb
public loc_514d07
public loc_514d0a
public loc_514d23
public loc_514d39
public loc_514d4a
.text segment byte public use32 'CODE'
_ZN7CCamera21CalculateGroundHeightEj:
mov al, byte ptr ds:[unk_b70040]
sub esp, 03Ch
test al, 1
push edi
mov edi, ecx
jne short loc_514bb4
or dword ptr ds:[unk_b70040], 1
mov dword ptr ds:[unk_b70034], 0
mov dword ptr ds:[unk_b70038], 0
mov dword ptr ds:[unk_b7003c], 0
loc_514bb4:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_514bc0
add eax, 030h
jmp short loc_514bc3
loc_514bc0:
lea eax, [edi + 4]
loc_514bc3:
mov ecx, dword ptr [eax]
fld dword ptr ds:[unk_b70034]
mov dword ptr [esp + 8], ecx
fsub dword ptr [esp + 8]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 0Ch], edx
mov eax, dword ptr [eax + 8]
fabs
fcomp dword ptr ds:[g_blendDist_]
mov dword ptr [esp + 010h], eax
fnstsw ax
test ah, 041h
je short loc_514c26
fld dword ptr ds:[unk_b70038]
fsub dword ptr [esp + 0Ch]
fabs
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
je short loc_514c26
fld dword ptr ds:[unk_b7003c]
fsub dword ptr [esp + 010h]
fabs
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
jne near ptr loc_514d23
loc_514c26:
push 0
push 0
push 1
push 0
push 0
push 0
push 1
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 034h]
push edx
lea eax, [esp + 02Ch]
push 0C47A0000h
push eax
mov dword ptr [esp + 03Ch], 0447A0000h
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je near ptr loc_514cfb
mov ecx, dword ptr [esp + 01Ch]
push esi
mov esi, dword ptr [esp + 8]
mov edx, dword ptr [esi + 014h]
test edx, edx
mov dword ptr ds:[unk_b70030], ecx
lea eax, [edx + 030h]
jne short loc_514c7c
lea eax, [esi + 4]
loc_514c7c:
movsx ecx, word ptr [esi + 022h]
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [ecx + 014h]
fld dword ptr [ecx + 014h]
fadd dword ptr [eax + 8]
fstp dword ptr ds:[unk_b7002c]
fld dword ptr [ecx + 0Ch]
fsub dword ptr [ecx]
fcomp dword ptr ds:[unk_858bb0]
fnstsw ax
test ah, 041h
je short loc_514cd3
fld dword ptr [ecx + 010h]
fsub dword ptr [ecx + 4]
fcomp dword ptr ds:[unk_858bb0]
fnstsw ax
test ah, 041h
je short loc_514cd3
test edx, edx
lea eax, [edx + 030h]
jne short loc_514cc5
lea eax, [esi + 4]
loc_514cc5:
fld dword ptr [eax + 8]
fadd dword ptr [ecx + 8]
fstp dword ptr ds:[unk_b70028]
jmp short loc_514cdd
loc_514cd3:
mov edx, dword ptr [esp + 020h]
mov dword ptr ds:[unk_b70028], edx
loc_514cdd:
fld dword ptr ds:[unk_b70028]
pop esi
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_514cfb
mov dword ptr ds:[unk_b70028], 0
loc_514cfb:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_514d07
add eax, 030h
jmp short loc_514d0a
loc_514d07:
lea eax, [edi + 4]
loc_514d0a:
mov ecx, dword ptr [eax]
mov dword ptr ds:[unk_b70034], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_b70038], edx
mov eax, dword ptr [eax + 8]
mov dword ptr ds:[unk_b7003c], eax
loc_514d23:
mov eax, dword ptr [esp + 044h]
cmp eax, 2
pop edi
jne short loc_514d39
fld dword ptr ds:[unk_b7002c]
add esp, 03Ch
ret 4
loc_514d39:
cmp eax, 1
jne short loc_514d4a
fld dword ptr ds:[unk_b70030]
add esp, 03Ch
ret 4
loc_514d4a:
fld dword ptr ds:[unk_b70028]
add esp, 03Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
