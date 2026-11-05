.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound11SetPositionE7CVector:near
extern _ZN8CAESound18StopSoundAndForgetEv:near
extern fZero:byte
extern sub_4ec550:near
extern sub_4ec6d0:near
extern unk_858b1c:byte
extern unk_858cdc:byte
extern unk_859008:byte
extern unk_85a708:byte
public _ZN20CAEScriptAudioEntity16UpdateParametersEP8CAESounds
public loc_4ec9b0
public loc_4ec9d7
public loc_4ec9da
public loc_4ec9fb
public loc_4eca37
public loc_4eca83
public loc_4eca9a
public loc_4ecac5
public loc_4ecad4
public loc_4ecb01
public loc_4ecb06
public loc_4ecb08
public loc_4ecb5b
public loc_4ecbc4
public loc_4ecc19
public loc_4ecc5c
public loc_4ecc61
public loc_4ecc6c
public loc_4ecc7d
public loc_4ecc8d
public loc_4ecc9a
public loc_4eccab
public loc_4eccad
public loc_4eccd4
public loc_4eccdd
.text segment byte public use32 'CODE'
_ZN20CAEScriptAudioEntity16UpdateParametersEP8CAESounds:
sub esp, 014h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 024h]
xor ebx, ebx
cmp esi, ebx
push edi
mov edi, ecx
mov dword ptr [esp + 018h], 0C47A0000h
mov dword ptr [esp + 01Ch], 0C47A0000h
mov dword ptr [esp + 020h], 0C47A0000h
je near ptr loc_4eccdd
xor ecx, ecx
lea eax, [edi + 09Ch]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], eax
nop
loc_4ec9b0:
cmp esi, dword ptr [eax + 4]
jne short loc_4ec9fb
cmp word ptr [esp + 02Ch], -1
je near ptr loc_4eccd4
mov eax, dword ptr [eax]
cmp eax, ebx
je near ptr loc_4eccad
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
je short loc_4ec9d7
lea eax, [ecx + 030h]
jmp short loc_4ec9da
loc_4ec9d7:
add eax, 4
loc_4ec9da:
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN8CAESound11SetPositionE7CVector
jmp near ptr loc_4eccad
loc_4ec9fb:
mov eax, dword ptr [esi + 0Ch]
cmp eax, 045Eh
mov ebp, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jg near ptr loc_4ecc6c
je near ptr loc_4ecbc4
cmp eax, 043Eh
jg near ptr loc_4ecb5b
je short loc_4eca9a
cmp eax, 068h
je short loc_4eca37
cmp eax, 0412h
je near ptr loc_4ecc7d
jmp near ptr loc_4eccad
loc_4eca37:
mov ecx, dword ptr [edi + 080h]
add ecx, 012Ch
cmp ebp, ecx
jbe short loc_4eca83
mov ecx, esi
call near ptr _ZN8CAESound18StopSoundAndForgetEv
push 040200000h
push ebx
push 03F800000h
push 0C1400000h
mov dword ptr [edi + 080h], ebx
mov edx, dword ptr [esi + 8]
push edx
lea eax, [esi + 024h]
push eax
push 03FDh
push 2
push 02Ch
push 028h
mov ecx, edi
call near ptr sub_4ec550
jmp near ptr loc_4eccad
loc_4eca83:
fld dword ptr [edi + 084h]
fstp dword ptr [esi + 014h]
fld dword ptr [edi + 088h]
fstp dword ptr [esi + 01Ch]
jmp near ptr loc_4eccad
loc_4eca9a:
mov ecx, dword ptr [edi + 080h]
add ecx, 01194h
cmp ebp, ecx
jbe short loc_4ecb08
fld dword ptr [esi + 014h]
fcom dword ptr ds:[unk_85a708]
fnstsw ax
test ah, 041h
jne short loc_4ecac5
fsub dword ptr ds:[unk_858b1c]
fstp dword ptr [esi + 014h]
jmp short loc_4ecad4
loc_4ecac5:
mov ecx, esi
fstp st(0)
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr [edi + 080h], ebx
loc_4ecad4:
fld dword ptr [esi + 01Ch]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4ecb06
fsub dword ptr ds:[unk_858cdc]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4ecb01
fstp st(0)
fld dword ptr ds:[fZero]
loc_4ecb01:
fstp dword ptr [esi + 01Ch]
jmp short loc_4ecb08
loc_4ecb06:
fstp st(0)
loc_4ecb08:
mov edx, dword ptr [edi + 080h]
add edx, 012C0h
cmp ebp, edx
jbe near ptr loc_4eccad
cmp byte ptr [edi + 07Ch], bl
jne near ptr loc_4eccad
push 03F800000h
push 040000000h
push ebx
push ebx
push 3
push 3
push 1
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
push eax
push ebx
lea eax, [esp + 034h]
push eax
push 0488h
mov ecx, edi
call near ptr sub_4ec6d0
mov byte ptr [edi + 07Ch], 1
jmp near ptr loc_4eccad
loc_4ecb5b:
cmp eax, 0459h
jne near ptr loc_4eccad
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + 0459h]
cmp dword ptr [edi + 08Ch], 03F800000h
mov dword ptr [esp + 028h], edx
fild dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
jne near ptr loc_4ecc19
fld dword ptr [esi + 014h]
fcom dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jp near ptr loc_4eccab
fadd dword ptr ds:[unk_858b1c]
fcom dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jnp near ptr loc_4ecc5c
fstp st(0)
fld dword ptr [esp + 028h]
fstp dword ptr [esi + 014h]
jmp near ptr loc_4eccad
loc_4ecbc4:
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 045Eh]
cmp dword ptr [edi + 08Ch], 03F800000h
mov dword ptr [esp + 028h], ecx
fild dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
jne short loc_4ecc19
fld dword ptr [esi + 014h]
fcom dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jp near ptr loc_4eccab
fadd dword ptr ds:[unk_858b1c]
fcom dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jnp short loc_4ecc5c
fstp st(0)
fld dword ptr [esp + 028h]
fstp dword ptr [esi + 014h]
jmp near ptr loc_4eccad
loc_4ecc19:
cmp dword ptr [edi + 08Ch], 040000000h
jne near ptr loc_4eccad
fld dword ptr [esp + 028h]
fsub dword ptr ds:[unk_859008]
fstp dword ptr [esp + 028h]
fld dword ptr [esi + 014h]
fcom dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
jne short loc_4ecc61
fsub dword ptr ds:[unk_858b1c]
fcom dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
je short loc_4ecc5c
fstp st(0)
fld dword ptr [esp + 028h]
loc_4ecc5c:
fstp dword ptr [esi + 014h]
jmp short loc_4eccad
loc_4ecc61:
mov ecx, esi
fstp st(0)
call near ptr _ZN8CAESound18StopSoundAndForgetEv
jmp short loc_4eccad
loc_4ecc6c:
sub eax, 047Bh
je short loc_4ecc8d
sub eax, 014h
je short loc_4ecc7d
sub eax, 0Ah
jne short loc_4eccad
loc_4ecc7d:
mov edx, dword ptr [edi + 080h]
add edx, 012Ch
cmp ebp, edx
jmp short loc_4ecc9a
loc_4ecc8d:
mov eax, dword ptr [edi + 080h]
add eax, 01F4h
cmp ebp, eax
loc_4ecc9a:
jbe short loc_4eccad
mov ecx, esi
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr [edi + 080h], ebx
jmp short loc_4eccad
loc_4eccab:
fstp st(0)
loc_4eccad:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
inc ecx
add eax, 020h
cmp ecx, 4
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_4ec9b0
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 8
loc_4eccd4:
add ecx, 5
shl ecx, 5
mov dword ptr [ecx + edi*1], ebx
loc_4eccdd:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
