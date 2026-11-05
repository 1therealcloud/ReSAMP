.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern LightStrengths:byte
extern NumExtraDirLightsInWorld:byte
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _ZN5CGame8currAreaE:byte
extern pExtraDirectionals:byte
extern unk_c88680:byte
extern unk_c88684:byte
extern unk_c88688:byte
public _Z26AddAnExtraDirectionalLightP7RpWorldffffff
public loc_735858
public loc_73585c
public loc_73586d
public loc_735877
public loc_73588f
public loc_73589f
public loc_7358af
public loc_7358c8
public loc_7358e2
public loc_7358fc
public loc_735915
public loc_73591f
public loc_735923
public loc_73593c
public loc_735941
public loc_735943
public loc_7359d9
.text segment byte public use32 'CODE'
_Z26AddAnExtraDirectionalLightP7RpWorldffffff:
fld dword ptr [esp + 014h]
sub esp, 014h
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
jne short loc_735858
fld dword ptr [esp + 028h]
jmp short loc_73585c
loc_735858:
fld dword ptr [esp + 02Ch]
loc_73585c:
fcom dword ptr [esp + 030h]
fnstsw ax
test ah, 041h
jne short loc_73586d
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
jmp short loc_735877
loc_73586d:
mov eax, dword ptr [esp + 030h]
fstp st(0)
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
loc_735877:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
push ebx
push esi
or esi, 0FFFFFFFFh
test eax, eax
mov ebx, 4
je short loc_73588f
mov ebx, 6
loc_73588f:
mov eax, dword ptr ds:[NumExtraDirLightsInWorld]
cmp eax, ebx
jge short loc_73589f
mov esi, eax
jmp near ptr loc_735943
loc_73589f:
fld dword ptr [esp + 8]
xor ecx, ecx
cmp ebx, 4
jl short loc_73591f
mov edx, 3
loc_7358af:
fcom dword ptr [ecx*4 + LightStrengths]
fnstsw ax
test ah, 041h
jne short loc_7358c8
fstp st(0)
mov esi, ecx
fld dword ptr [ecx*4 + LightStrengths]
loc_7358c8:
fcom dword ptr [ecx*4 + unk_c88680]
fnstsw ax
test ah, 041h
jne short loc_7358e2
fstp st(0)
lea esi, [edx - 2]
fld dword ptr [ecx*4 + unk_c88680]
loc_7358e2:
fcom dword ptr [ecx*4 + unk_c88684]
fnstsw ax
test ah, 041h
jne short loc_7358fc
fstp st(0)
lea esi, [edx - 1]
fld dword ptr [ecx*4 + unk_c88684]
loc_7358fc:
fcom dword ptr [ecx*4 + unk_c88688]
fnstsw ax
test ah, 041h
jne short loc_735915
fstp st(0)
mov esi, edx
fld dword ptr [ecx*4 + unk_c88688]
loc_735915:
add edx, 4
add ecx, 4
cmp edx, ebx
jl short loc_7358af
loc_73591f:
cmp ecx, ebx
jge short loc_735941
loc_735923:
fcom dword ptr [ecx*4 + LightStrengths]
fnstsw ax
test ah, 041h
jne short loc_73593c
fstp st(0)
mov esi, ecx
fld dword ptr [ecx*4 + LightStrengths]
loc_73593c:
inc ecx
cmp ecx, ebx
jl short loc_735923
loc_735941:
fstp st(0)
loc_735943:
test esi, esi
jl near ptr loc_7359d9
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 038h]
mov dword ptr [esp + 0Ch], ecx
push edi
lea ecx, [esp + 010h]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [esi*4 + pExtraDirectionals]
push ecx
push edx
mov dword ptr [esp + 020h], eax
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
fld dword ptr [esp + 030h]
mov eax, dword ptr [esi*4 + pExtraDirectionals]
fchs
mov edi, dword ptr [eax + 4]
fstp dword ptr [edi + 030h]
fld dword ptr [esp + 034h]
lea eax, [edi + 010h]
fchs
push eax
fstp dword ptr [eax + 024h]
fld dword ptr [esp + 03Ch]
fchs
fstp dword ptr [eax + 028h]
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
push edi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
fld dword ptr [esp + 01Ch]
mov ecx, dword ptr [esi*4 + pExtraDirectionals]
mov byte ptr [ecx + 2], 1
fstp dword ptr [esi*4 + LightStrengths]
mov eax, dword ptr ds:[NumExtraDirLightsInWorld]
add esp, 010h
inc eax
cmp eax, ebx
pop edi
mov dword ptr ds:[NumExtraDirLightsInWorld], eax
jl short loc_7359d9
mov dword ptr ds:[NumExtraDirLightsInWorld], ebx
loc_7359d9:
pop esi
pop ebx
add esp, 014h
ret
db 090h
.text ends
end
