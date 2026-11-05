.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _CSurfaceData__isAudGrass:near
extern _CSurfaceData__isAudMetal:near
extern _CSurfaceData__isAudWater:near
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4db450:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern g_surfaceInfos:byte
extern sub_4daac0:near
extern unk_858b3c:byte
extern unk_858c24:byte
extern unk_858c98:byte
extern unk_858f34:byte
extern unk_858fc4:byte
extern unk_85f09c:byte
extern unk_85f0a0:byte
extern unk_8ad914:byte
public sub_4db450
public loc_4db52c
public loc_4db540
public loc_4db545
public loc_4db55e
public loc_4db5b6
public loc_4db5bf
public loc_4db625
public loc_4db636
public loc_4db653
public loc_4db682
public loc_4db684
public loc_4db68a
public loc_4db6fb
public loc_4db702
public loc_4db709
public loc_4db70b
public loc_4db783
.text segment byte public use32 'CODE'
sub_4db450:
push -1
push offset _eh_handler_4db450
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 08Ch
push ebx
push ebp
push esi
xor eax, eax
push edi
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 014h], 0C2C80000h
mov dword ptr [esp + 030h], eax
mov cl, byte ptr [esp + 0B4h]
cmp cl, 03Fh
mov edi, dword ptr [esp + 0B0h]
mov esi, dword ptr [esp + 0ACh]
mov dword ptr [esp + 0A4h], eax
jne near ptr loc_4db545
mov bl, byte ptr [esp + 0B8h]
cmp bl, 03Fh
jne near ptr loc_4db540
fld dword ptr [esi + 04Ch]
fsub dword ptr [edi + 04Ch]
fld dword ptr [esi + 048h]
fsub dword ptr [edi + 048h]
fld dword ptr [esi + 044h]
fsub dword ptr [edi + 044h]
fld dword ptr [esi + 058h]
fsub dword ptr [edi + 058h]
fld dword ptr [esi + 054h]
fsub dword ptr [edi + 054h]
fld dword ptr [esi + 050h]
fsub dword ptr [edi + 050h]
fstp dword ptr [esp + 01Ch]
fld st(2)
fmul st(0), st(3)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(5)
fmul st(0), st(6)
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcompp
fstp st(0)
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_4db52c
fld dword ptr [esi + 04Ch]
fsub dword ptr [edi + 04Ch]
fld dword ptr [esi + 048h]
fsub dword ptr [edi + 048h]
fld dword ptr [esi + 044h]
fsub dword ptr [edi + 044h]
jmp near ptr loc_4db5bf
loc_4db52c:
fld dword ptr [esi + 058h]
fsub dword ptr [edi + 058h]
fld dword ptr [esi + 054h]
fsub dword ptr [edi + 054h]
fld dword ptr [esi + 050h]
fsub dword ptr [edi + 050h]
jmp short loc_4db5bf
loc_4db540:
cmp bl, 03Eh
jne short loc_4db55e
loc_4db545:
mov bl, byte ptr [esp + 0B8h]
cmp bl, 03Fh
jne near ptr loc_4db684
cmp cl, 03Eh
je near ptr loc_4db684
loc_4db55e:
fld dword ptr [esi + 04Ch]
mov eax, dword ptr [esi + 050h]
fld dword ptr [esi + 048h]
mov dword ptr [esp + 010h], eax
fld dword ptr [esi + 044h]
fld dword ptr [esi + 058h]
fld dword ptr [esi + 054h]
fld st(2)
fmul st(0), st(3)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(5)
fmul st(0), st(6)
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcompp
fstp st(0)
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_4db5b6
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
jmp short loc_4db5bf
loc_4db5b6:
fld dword ptr [esi + 058h]
fld dword ptr [esi + 054h]
fld dword ptr [esi + 050h]
loc_4db5bf:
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
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_4db682
movzx edx, cl
shl edx, 4
movzx eax, bl
fild dword ptr [edx + unk_8ad914]
shl eax, 4
fimul dword ptr [eax + unk_8ad914]
fmulp st(1), st(0)
fmul dword ptr ds:[unk_858fc4]
fsqrt
fmul dword ptr ds:[unk_858b3c]
fcom dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 5
jnp short loc_4db625
fstp st(0)
fld dword ptr ds:[unk_858c24]
loc_4db625:
mov al, byte ptr [esp + 0C4h]
test al, al
je short loc_4db636
fmul dword ptr ds:[unk_85f0a0]
loc_4db636:
fld dword ptr ds:[unk_85f09c]
fmul st(0), st(1)
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_4db653
fstp st(0)
fld dword ptr ds:[fOne]
loc_4db653:
fldlg2
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
fxch st(1)
movsx eax, byte ptr [edx + 074h]
mov dword ptr [esp + 014h], eax
fyl2x
fmul dword ptr ds:[g_blendDist_]
fiadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fcom dword ptr ds:[unk_858f34]
fnstsw ax
test ah, 041h
je short loc_4db68a
loc_4db682:
fstp st(0)
loc_4db684:
fld dword ptr ds:[unk_858f34]
loc_4db68a:
fmul dword ptr ds:[unk_858c98]
movzx ebp, cl
push ebp
mov ecx, offset g_surfaceInfos
fstp dword ptr [esp + 014h]
call near ptr _CSurfaceData__isAudGrass
test al, al
jne short loc_4db709
movzx ebx, bl
push ebx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudGrass
test al, al
jne short loc_4db709
push ebp
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudWater
test al, al
jne short loc_4db702
push ebx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudWater
test al, al
jne short loc_4db702
push ebp
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudMetal
test al, al
jne short loc_4db6fb
push ebx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudMetal
test al, al
jne short loc_4db6fb
mov eax, 1
jmp short loc_4db70b
loc_4db6fb:
mov eax, 2
jmp short loc_4db70b
loc_4db702:
mov eax, 3
jmp short loc_4db70b
loc_4db709:
xor eax, eax
loc_4db70b:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
push 0
push 0
push 4
push 0
push 03F800000h
push ecx
mov ecx, dword ptr [esp + 0D8h]
mov ebx, dword ptr [ecx]
push 040000000h
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebx
mov ebx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], ebx
mov ebx, dword ptr [esp + 044h]
push ebx
push eax
mov dword ptr [edx + 8], ecx
push 2
lea ecx, [esp + 060h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea edx, [esp + 028h]
push edx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
test eax, eax
je short loc_4db783
mov ecx, dword ptr [esp + 0B4h]
push 2
push eax
mov eax, dword ptr [esp + 0C0h]
push eax
push ecx
push edi
push esi
mov ecx, ebx
call near ptr sub_4daac0
loc_4db783:
lea ecx, [esp + 028h]
mov dword ptr [esp + 0A4h], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 09Ch]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 098h
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
