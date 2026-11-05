.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c13GetPlayStatusEv:near
extern _ZN10FxSystem_c18GetCompositeMatrixEP11RwMatrixTag:near
extern _ZN8CAESound11SetPositionE7CVector:near
extern _ZN8CAESound18StopSoundAndForgetEv:near
extern fOne:byte
extern unk_858ca0:byte
extern unk_858f34:byte
extern unk_859014:byte
extern unk_859ce4:byte
public _ZN18CAEFireAudioEntity16UpdateParametersEP8CAESounds
public loc_4dcfad
public loc_4dcfd7
public loc_4dcfe2
public loc_4dcfe9
public loc_4dcfeb
public loc_4dcff3
public loc_4dd019
public loc_4dd02a
public loc_4dd052
public loc_4dd090
public loc_4dd0b2
.text segment byte public use32 'CODE'
_ZN18CAEFireAudioEntity16UpdateParametersEP8CAESounds:
mov ax, word ptr [esp + 8]
sub esp, 040h
test ax, ax
push esi
push edi
mov esi, ecx
jle near ptr loc_4dd090
mov ecx, dword ptr [esi + 084h]
test ecx, ecx
mov edi, dword ptr [esp + 04Ch]
je short loc_4dcfad
lea eax, [esp + 8]
push eax
call near ptr _ZN10FxSystem_c18GetCompositeMatrixEP11RwMatrixTag
mov ecx, dword ptr [esp + 038h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 048h]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr _ZN8CAESound11SetPositionE7CVector
loc_4dcfad:
mov eax, dword ptr [edi + 0Ch]
cmp eax, 1
jne short loc_4dcff3
fld dword ptr [edi + 014h]
fcom dword ptr [edi + 010h]
fnstsw ax
test ah, 5
jp short loc_4dcfe2
fadd dword ptr ds:[unk_858ca0]
fcom dword ptr [edi + 010h]
fnstsw ax
test ah, 5
jnp short loc_4dcfd7
fstp st(0)
fld dword ptr [edi + 010h]
loc_4dcfd7:
fstp dword ptr [edi + 014h]
pop edi
pop esi
add esp, 040h
ret 8
loc_4dcfe2:
mov dword ptr [edi + 0Ch], 2
loc_4dcfe9:
fstp st(0)
loc_4dcfeb:
pop edi
pop esi
add esp, 040h
ret 8
loc_4dcff3:
cmp eax, 2
jne short loc_4dd02a
fld dword ptr [edi + 014h]
fcom dword ptr ds:[unk_859ce4]
fnstsw ax
test ah, 041h
jne short loc_4dd019
fsub dword ptr ds:[unk_858f34]
fstp dword ptr [edi + 014h]
pop edi
pop esi
add esp, 040h
ret 8
loc_4dd019:
mov ecx, edi
fstp st(0)
call near ptr _ZN8CAESound18StopSoundAndForgetEv
pop edi
pop esi
add esp, 040h
ret 8
loc_4dd02a:
cmp eax, 4
jne short loc_4dd052
mov ecx, dword ptr [esi + 084h]
test ecx, ecx
je short loc_4dcfeb
call near ptr _ZN10FxSystem_c13GetPlayStatusEv
cmp eax, 1
jne short loc_4dcfeb
mov dword ptr [edi + 014h], 0C2C80000h
pop edi
pop esi
add esp, 040h
ret 8
loc_4dd052:
cmp eax, 3
jne short loc_4dcfeb
mov ecx, dword ptr [esi + 084h]
test ecx, ecx
je short loc_4dcfeb
call near ptr _ZN10FxSystem_c13GetPlayStatusEv
cmp eax, 1
jne short loc_4dcfeb
fld dword ptr [edi + 014h]
fcom dword ptr ds:[unk_859014]
fnstsw ax
test ah, 041h
jne near ptr loc_4dcfe9
fsub dword ptr ds:[fOne]
fstp dword ptr [edi + 014h]
pop edi
pop esi
add esp, 040h
ret 8
loc_4dd090:
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne near ptr loc_4dcfeb
mov eax, dword ptr [esp + 04Ch]
cmp eax, dword ptr [esi + 07Ch]
jne short loc_4dd0b2
mov dword ptr [esi + 07Ch], 0
pop edi
pop esi
add esp, 040h
ret 8
loc_4dd0b2:
cmp eax, dword ptr [esi + 080h]
jne near ptr loc_4dcfeb
pop edi
mov dword ptr [esi + 080h], 0
pop esi
add esp, 040h
ret 8
.text ends
end
