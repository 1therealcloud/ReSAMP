.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound11SetPositionE7CVector:near
extern _ZN8CAESound18StopSoundAndForgetEv:near
extern __ftol2:near
extern g_blendDist_:byte
extern unk_858cc8:byte
public _ZN17CAEPedAudioEntity16UpdateParametersEP8CAESounds
public loc_4e11a9
public loc_4e11ac
public loc_4e11cd
public loc_4e11ec
public loc_4e120b
public loc_4e1225
public loc_4e1248
public loc_4e1271
public loc_4e1291
public loc_4e12ec
public loc_4e12f4
public loc_4e130c
public loc_4e1339
public loc_4e133b
public loc_4e1340
public loc_4e134c
.text segment byte public use32 'CODE'
_ZN17CAEPedAudioEntity16UpdateParametersEP8CAESounds:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0A0h]
push edi
mov edi, dword ptr [esp + 0Ch]
cmp edi, eax
jne short loc_4e11cd
cmp word ptr [esp + 010h], -1
jne short loc_4e120b
mov dword ptr [esi + 0A0h], 0
pop edi
pop esi
ret 8
loc_4e11a9:
lea eax, [esi + 4]
loc_4e11ac:
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, edi
call near ptr _ZN8CAESound11SetPositionE7CVector
pop edi
pop esi
ret 8
loc_4e11cd:
cmp edi, dword ptr [esi + 09Ch]
jne short loc_4e11ec
cmp word ptr [esp + 010h], -1
jne short loc_4e120b
mov dword ptr [esi + 09Ch], 0
pop edi
pop esi
ret 8
loc_4e11ec:
cmp edi, dword ptr [esi + 0A4h]
jne short loc_4e1225
cmp word ptr [esp + 010h], -1
jne short loc_4e120b
mov dword ptr [esi + 0A4h], 0
pop edi
pop esi
ret 8
loc_4e120b:
mov esi, dword ptr [esi + 094h]
test esi, esi
db 0Fh,084h,022h,01h,00h,00h ; je 0x4e133b
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_4e11a9
add eax, 030h
jmp short loc_4e11ac
loc_4e1225:
cmp edi, dword ptr [esi + 0150h]
jne short loc_4e1248
cmp word ptr [esp + 010h], -1
db 0Fh,085h,02h,01h,00h,00h ; jne 0x4e133b
mov dword ptr [esi + 0150h], 0
pop edi
pop esi
ret 8
loc_4e1248:
cmp word ptr [esp + 010h], 0
db 0Fh,08Ch,0E7h,00h,00h,00h ; jl 0x4e133b
mov eax, dword ptr [edi + 0Ch]
add eax, -03Ch
cmp eax, 010h
db 0Fh,087h,0D8h,00h,00h,00h ; ja 0x4e133b
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x4e134c]
dd offset loc_4e134c
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x4e1340]
dd offset loc_4e1340
loc_4e1271:
fld dword ptr [edi + 010h]
call near ptr __ftol2
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
jb near ptr loc_4e133b
mov dword ptr [edi + 01Ch], 03F800000h
pop edi
pop esi
ret 8
loc_4e1291:
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [edx + 04Ch]
mov ecx, dword ptr [esi + 080h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 064h
cmp eax, ecx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
jbe short loc_4e130c
fld dword ptr [esp + 010h]
fsub dword ptr ds:[g_blendDist_]
fstp dword ptr [esp + 010h]
fld dword ptr [edi + 014h]
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_4e12f4
fsub dword ptr ds:[unk_858cc8]
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
je short loc_4e12ec
fstp st(0)
fld dword ptr [esp + 010h]
loc_4e12ec:
fstp dword ptr [edi + 014h]
pop edi
pop esi
ret 8
loc_4e12f4:
mov ecx, edi
fstp st(0)
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr [esi + 080h], 0
pop edi
pop esi
ret 8
loc_4e130c:
fld dword ptr [edi + 014h]
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_4e1339
fadd dword ptr ds:[unk_858cc8]
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jnp short loc_4e12ec
fstp st(0)
fld dword ptr [esp + 010h]
fstp dword ptr [edi + 014h]
pop edi
pop esi
ret 8
loc_4e1339:
fstp st(0)
loc_4e133b:
pop edi
pop esi
ret 8
loc_4e1340:
dd offset loc_4e1271
dd offset loc_4e1291
dd offset loc_4e133b
loc_4e134c:
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,02h,02h
db 01h,090h,090h,090h
.text ends
end
