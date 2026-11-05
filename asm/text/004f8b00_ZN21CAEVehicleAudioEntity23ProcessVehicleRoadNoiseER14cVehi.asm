.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CSurfaceData__isAudGrass:near
extern _CSurfaceData__isAudGravel:near
extern _CSurfaceData__isAudLongGrass:near
extern _CSurfaceData__isAudSand:near
extern _CSurfaceData__isAudWater:near
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern g_surfaceInfos:byte
extern sub_4f84d0:near
extern unk_859060:byte
extern unk_85a310:byte
extern unk_862cf4:byte
extern unk_862cf8:byte
extern unk_8cbd00:byte
extern unk_8cbd04:byte
extern unk_8cbd08:byte
extern unk_8cbd0c:byte
extern unk_8cbd10:byte
extern unk_b6b9e4:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN21CAEVehicleAudioEntity23ProcessVehicleRoadNoiseER14cVehicleParams
public loc_4f8b30
public loc_4f8b3b
public loc_4f8b44
public loc_4f8b65
public loc_4f8b70
public loc_4f8bab
public loc_4f8baf
public loc_4f8bc0
public loc_4f8bcf
public loc_4f8bd2
public loc_4f8c17
public loc_4f8cb0
public loc_4f8cd5
public loc_4f8cf3
public loc_4f8cf8
public loc_4f8d26
public loc_4f8d28
public loc_4f8d44
public loc_4f8d4c
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity23ProcessVehicleRoadNoiseER14cVehicleParams:
sub esp, 0Ch
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 4]
push edi
or edi, 0FFFFFFFFh
test eax, eax
mov ebp, ecx
mov dword ptr [esp + 018h], 0C2C80000h
mov dword ptr [esp + 010h], 03F800000h
je short loc_4f8b3b
cmp eax, 9
je short loc_4f8b30
mov cl, 4
jmp short loc_4f8b44
loc_4f8b30:
mov eax, dword ptr [esi + 010h]
mov cl, byte ptr [eax + 0804h]
jmp short loc_4f8b44
loc_4f8b3b:
mov ecx, dword ptr [esi + 010h]
mov cl, byte ptr [ecx + 0960h]
loc_4f8b44:
mov ebx, dword ptr [esi + 010h]
movsx eax, word ptr [ebx + 022h]
add eax, 0FFFFFE4Dh
cmp eax, 09Ch
db 077h,0Eh ; ja 0x4f8b65
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x4f8d4c]
dd offset loc_4f8d4c
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x4f8d44]
dd offset loc_4f8d44
loc_4f8b65:
mov eax, dword ptr [esi + 014h]
test eax, eax
je near ptr loc_4f8d28
loc_4f8b70:
test cl, cl
jbe near ptr loc_4f8d28
fld dword ptr [esi + 01Ch]
fabs
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_4f8d26
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4f8bab
fstp st(0)
mov dword ptr [esp + 020h], 03F800000h
jmp short loc_4f8baf
loc_4f8bab:
fstp dword ptr [esp + 020h]
loc_4f8baf:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
lea edx, [eax + 030h]
jne short loc_4f8bc0
mov edx, offset unk_b6f02c
loc_4f8bc0:
mov eax, dword ptr [ebp + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4f8bcf
lea eax, [ecx + 030h]
jmp short loc_4f8bd2
loc_4f8bcf:
add eax, 4
loc_4f8bd2:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fdiv dword ptr ds:[unk_8cbd10]
fld st(0)
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 5
jp short loc_4f8c17
fstp st(0)
fld qword ptr ds:[unk_85a310]
loc_4f8c17:
fmul qword ptr ds:[unk_859060]
movzx eax, byte ptr [ebx + 0BAh]
push eax
fadd qword ptr ds:[unk_862cf8]
mov ecx, offset g_surfaceInfos
fstp dword ptr [esp + 014h]
call near ptr _CSurfaceData__isAudGrass
test al, al
jne near ptr loc_4f8cd5
mov ecx, dword ptr [esi + 010h]
movzx edx, byte ptr [ecx + 0BAh]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudLongGrass
test al, al
jne short loc_4f8cd5
mov eax, dword ptr [esi + 010h]
movzx ecx, byte ptr [eax + 0BAh]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudGravel
test al, al
jne short loc_4f8cb0
mov edx, dword ptr [esi + 010h]
movzx eax, byte ptr [edx + 0BAh]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudSand
test al, al
jne short loc_4f8cb0
mov ecx, dword ptr [esi + 010h]
movzx edx, byte ptr [ecx + 0BAh]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudWater
test al, al
jne short loc_4f8cb0
mov eax, dword ptr ds:[unk_8cbd00]
mov dword ptr [esp + 014h], eax
jmp short loc_4f8cf3
loc_4f8cb0:
fld dword ptr ds:[unk_8cbd0c]
mov edi, 016h
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fld dword ptr ds:[unk_8cbd08]
fadd dword ptr ds:[unk_8cbd00]
fstp dword ptr [esp + 014h]
jmp short loc_4f8cf8
loc_4f8cd5:
fld dword ptr ds:[unk_8cbd04]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fld dword ptr ds:[unk_b6b9e4]
fadd dword ptr ds:[unk_8cbd00]
fstp dword ptr [esp + 014h]
loc_4f8cf3:
mov edi, 015h
loc_4f8cf8:
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_862cf4]
fnstsw ax
test ah, 041h
jne short loc_4f8d28
mov ecx, dword ptr [esp + 020h]
push ecx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 4
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 018h]
jmp short loc_4f8d28
loc_4f8d26:
fstp st(0)
loc_4f8d28:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 010h]
push edx
push eax
push edi
mov ecx, ebp
call near ptr sub_4f84d0
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 4
loc_4f8d44:
dd offset loc_4f8b70
dd offset loc_4f8b65
loc_4f8d4c:
db 00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,00h,01h,01h,01h,01h,01h,01h,00h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
