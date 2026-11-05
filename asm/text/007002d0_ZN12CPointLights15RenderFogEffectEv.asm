.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN12CPointLights29ProcessVerticalLineUsingCacheE7CVectorPf:near
extern _ZN12CPointLights7aLightsE:byte
extern _ZN12CPointLights9NumLightsE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb:near
extern _ZN7CSprite16InitSpriteBufferEv:near
extern _ZN7CSprite17FlushSpriteBufferEv:near
extern _ZN7CSprite40RenderBufferedOneXLUSprite_Rotate_AspectEfffffhhhsffh:near
extern _ZN8CWeather9FoggynessE:byte
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern gpCloudTex:byte
extern unk_85862c:byte
extern unk_858b40:byte
extern unk_858b48:byte
extern unk_858c80:byte
extern unk_858cb0:byte
extern unk_858cc4:byte
extern unk_858ccc:byte
extern unk_858fa8:byte
extern unk_858fe8:byte
extern unk_859918:byte
extern unk_85f0fc:byte
extern unk_8652f8:byte
extern unk_872600:byte
extern unk_872608:byte
extern unk_87260c:byte
extern unk_872610:byte
extern unk_872618:byte
extern unk_8d5068:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c3f0e4:byte
extern unk_c3f0e8:byte
extern unk_c3f0ec:byte
extern unk_c3f0f0:byte
extern unk_c3f0f4:byte
extern unk_c3f0fc:byte
extern unk_c3f100:byte
extern unk_c3f104:byte
extern unk_c3f10c:byte
extern unk_c3f10d:byte
public _ZN12CPointLights15RenderFogEffectEv
public loc_700360
public loc_70037a
public loc_70039d
public loc_7003fe
public loc_700410
public loc_70041e
public loc_70043b
public loc_700445
public loc_70048e
public loc_7004cc
public loc_7004e3
public loc_7004f2
public loc_70078e
public loc_700821
public loc_700823
public loc_700842
public loc_700856
public loc_700866
public loc_7008db
public loc_700919
public loc_700934
public loc_70094f
public loc_700953
public loc_7009c2
public loc_7009cd
public loc_700a19
public loc_700a2f
public loc_700adc
public loc_700b75
public loc_700b77
public loc_700b96
public loc_700ba7
public loc_700ba9
public loc_700bc3
public loc_700bd2
.text segment byte public use32 'CODE'
_ZN12CPointLights15RenderFogEffectEv:
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
sub esp, 0C8h
test al, al
push ebx
push ebp
push esi
push edi
jne near ptr loc_700bd2
mov eax, dword ptr ds:[_RwEngineInstance]
xor esi, esi
push esi
push 0Eh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[gpCloudTex]
mov ecx, dword ptr [eax]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
add esp, 038h
call near ptr _ZN7CSprite16InitSpriteBufferEv
cmp dword ptr ds:[_ZN12CPointLights9NumLightsE], esi
mov dword ptr [esp + 054h], esi
jle near ptr loc_700bc3
mov edi, edi
loc_700360:
mov al, byte ptr [esi + unk_c3f10d]
cmp al, 1
je short loc_70037a
cmp al, 2
jne near ptr loc_700ba9
cmp al, 1
jne near ptr loc_7003fe
loc_70037a:
fld dword ptr ds:[_ZN8CWeather9FoggynessE]
mov dword ptr [esp + 028h], 041100000h
fst dword ptr [esp + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_700ba9
loc_70039d:
mov al, byte ptr [esi + unk_c3f10c]
cmp al, 1
jne near ptr loc_700856
fld dword ptr [esi + unk_c3f0ec]
fmul dword ptr ds:[unk_858ccc]
fld dword ptr [esi + unk_c3f0f0]
fmul dword ptr ds:[unk_858ccc]
fstp dword ptr [esp + 0A4h]
fadd dword ptr [esi + _ZN12CPointLights7aLightsE]
fld dword ptr [esp + 0A4h]
fadd dword ptr [esi + unk_c3f0e4]
fstp dword ptr [esp + 07Ch]
fcom dword ptr [esi + _ZN12CPointLights7aLightsE]
fnstsw ax
test ah, 5
jp short loc_700410
mov eax, dword ptr [esi + _ZN12CPointLights7aLightsE]
fstp dword ptr [esp + 038h]
mov dword ptr [esp + 030h], eax
jmp short loc_70041e
loc_7003fe:
mov dword ptr [esp + 03Ch], 03ECCCCCDh
mov dword ptr [esp + 028h], 040400000h
jmp short loc_70039d
loc_700410:
mov ecx, dword ptr [esi + _ZN12CPointLights7aLightsE]
fstp dword ptr [esp + 030h]
mov dword ptr [esp + 038h], ecx
loc_70041e:
fld dword ptr [esp + 07Ch]
fcomp dword ptr [esi + unk_c3f0e4]
fnstsw ax
test ah, 5
jp short loc_70043b
fld dword ptr [esp + 07Ch]
fld dword ptr [esi + unk_c3f0e4]
jmp short loc_700445
loc_70043b:
fld dword ptr [esi + unk_c3f0e4]
fld dword ptr [esp + 07Ch]
loc_700445:
fld dword ptr [esp + 038h]
fsub dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 030h]
fadd dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 030h]
fxch st(1)
fsub dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 014h]
fadd dword ptr ds:[unk_858c80]
fld dword ptr [esp + 038h]
call near ptr __ftol2
movsx eax, ax
mov edx, eax
and edx, 080000003h
jns short loc_70048e
dec edx
or edx, 0FFFFFFFCh
inc edx
loc_70048e:
fld dword ptr [esp + 030h]
sub eax, edx
mov ebx, eax
mov dword ptr [esp + 01Ch], ebx
call near ptr __ftol2
movsx eax, ax
lea edi, [eax + 4]
cmp ebx, edi
mov dword ptr [esp + 040h], edi
jg near ptr loc_700ba7
fld dword ptr [esp + 014h]
call near ptr __ftol2
movsx eax, ax
mov ecx, eax
and ecx, 080000003h
jns short loc_7004cc
dec ecx
or ecx, 0FFFFFFFCh
inc ecx
loc_7004cc:
mov ebp, eax
sub ebp, ecx
mov dword ptr [esp + 034h], ebp
call near ptr __ftol2
movsx eax, ax
add eax, 4
mov dword ptr [esp + 044h], eax
loc_7004e3:
cmp ebp, eax
mov dword ptr [esp + 018h], ebp
jg near ptr loc_700842
sar ebx, 2
loc_7004f2:
mov edx, ebp
sar edx, 2
xor dl, bl
and edx, 0Fh
mov al, dl
test al, 1
mov dword ptr [esp + 014h], edx
je near ptr loc_700823
fild dword ptr [esp + 01Ch]
mov di, dx
sar di, 1
fst dword ptr [esp + 024h]
fsub dword ptr [esi + _ZN12CPointLights7aLightsE]
fstp dword ptr [esp + 020h]
fild dword ptr [esp + 018h]
fst dword ptr [esp + 018h]
fsub dword ptr [esi + unk_c3f0e4]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 020h]
fmul dword ptr [esi + unk_c3f0ec]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esi + unk_c3f0f0]
faddp st(1), st(0)
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_700823
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858ccc]
fnstsw ax
test ah, 5
jp near ptr loc_700823
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fsubp st(1), st(0)
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp near ptr loc_700823
fld dword ptr [esi + unk_c3f0e8]
mov eax, dword ptr [esp + 024h]
fadd dword ptr ds:[unk_85862c]
mov ecx, dword ptr [esp + 018h]
push 0
push 0
push 1
push 0
push 0
push 0
push 1
lea edx, [esp + 0B8h]
push edx
mov dword ptr [esp + 078h], eax
fstp dword ptr [esp + 080h]
fld dword ptr [esp + 080h]
lea eax, [esp + 0CCh]
fsub dword ptr ds:[g_blendDist_]
push eax
push ecx
mov dword ptr [esp + 084h], ecx
lea ecx, [esp + 080h]
fstp dword ptr [esp]
push ecx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je near ptr loc_700823
fld dword ptr [esp + 0B4h]
fadd dword ptr ds:[unk_859918]
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 024h]
fsub dword ptr [esi + _ZN12CPointLights7aLightsE]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fsub dword ptr [esi + unk_c3f0e4]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 060h]
fsub dword ptr [esi + unk_c3f0e8]
fst dword ptr [esp + 014h]
fmul dword ptr [esi + unk_c3f0f4]
fld dword ptr [esp + 020h]
fmul dword ptr [esi + unk_c3f0ec]
faddp st(1), st(0)
fld dword ptr [esp + 02Ch]
fmul dword ptr [esi + unk_c3f0f0]
faddp st(1), st(0)
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_700823
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858ccc]
fnstsw ax
test ah, 5
jp near ptr loc_700823
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fsubr dword ptr [esp + 014h]
fcom dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp near ptr loc_700821
fsqrt
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 060h]
push 1
mov dword ptr [esp + 094h], edx
push 1
lea edx, [esp + 074h]
push edx
mov dword ptr [esp + 0A0h], eax
lea eax, [esp + 070h]
mov dword ptr [esp + 0A4h], ecx
push eax
lea ecx, [esp + 058h]
push ecx
lea edx, [esp + 0A4h]
push edx
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_85f0fc]
fld dword ptr [esp + 02Ch]
fsqrt
fdivr dword ptr [esp + 028h]
fmul dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858b40]
fld st(1)
fmul st(0), st(2)
fsubr dword ptr ds:[fOne]
fmulp st(1), st(0)
fld st(2)
fmul dword ptr ds:[unk_858cc4]
fxch st(3)
fmul dword ptr ds:[unk_858cc4]
fmulp st(3), st(0)
fxch st(2)
fsubr dword ptr ds:[fOne]
fmulp st(2), st(0)
fxch st(1)
fstp dword ptr [esp + 028h]
fstp st(0)
call near ptr _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb
add esp, 018h
test al, al
je near ptr loc_700823
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and eax, 01FFFh
test eax, eax
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
movsx edi, di
push 0FFh
jge short loc_70078e
fadd qword ptr ds:[unk_872618]
loc_70078e:
fmul qword ptr ds:[unk_872610]
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 05Ch]
fstp dword ptr [esp]
fld dword ptr [esp + 01Ch]
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi + unk_c3f104]
push eax
call near ptr __ftol2
fld dword ptr [esp + 020h]
fmul dword ptr [esi + unk_c3f100]
push eax
call near ptr __ftol2
fld dword ptr [esp + 024h]
fmul dword ptr [esi + unk_c3f0fc]
push eax
call near ptr __ftol2
fld dword ptr [esp + 084h]
fmul dword ptr [edi*4 + unk_8d5068]
mov ecx, dword ptr [esp + 068h]
mov edx, dword ptr [esp + 064h]
push eax
mov eax, dword ptr [esp + 064h]
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [esp + 088h]
fmul dword ptr [edi*4 + unk_8d5068]
fstp dword ptr [esp]
push ecx
push edx
push eax
call near ptr _ZN7CSprite40RenderBufferedOneXLUSprite_Rotate_AspectEfffffhhhsffh
add esp, 030h
jmp short loc_700823
loc_700821:
fstp st(0)
loc_700823:
mov eax, dword ptr [esp + 044h]
add ebp, 4
cmp ebp, eax
mov dword ptr [esp + 018h], ebp
jle near ptr loc_7004f2
mov ebx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 040h]
mov ebp, dword ptr [esp + 034h]
loc_700842:
add ebx, 4
cmp ebx, edi
mov dword ptr [esp + 01Ch], ebx
jle near ptr loc_7004e3
jmp near ptr loc_700ba9
loc_700856:
test al, al
je short loc_700866
cmp al, 4
je short loc_700866
cmp al, 3
jne near ptr loc_700ba9
loc_700866:
lea ecx, [esp + 068h]
push ecx
lea edi, [esi + _ZN12CPointLights7aLightsE]
sub esp, 0Ch
mov edx, edi
mov ecx, dword ptr [edx]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
call near ptr _ZN12CPointLights29ProcessVerticalLineUsingCacheE7CVectorPf
add esp, 010h
test al, al
je near ptr loc_700ba9
fld dword ptr [edi]
fsub dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fadd dword ptr [edi]
fstp dword ptr [esp + 030h]
fld dword ptr [esi + unk_c3f0e4]
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fadd dword ptr [esi + unk_c3f0e4]
fstp dword ptr [esp + 034h]
call near ptr __ftol2
movsx eax, ax
mov ecx, eax
and ecx, 080000001h
jns short loc_7008db
dec ecx
or ecx, 0FFFFFFFEh
inc ecx
loc_7008db:
fld dword ptr [esp + 030h]
sub eax, ecx
mov edi, eax
mov dword ptr [esp + 024h], edi
call near ptr __ftol2
movsx eax, ax
lea ebp, [eax + 2]
cmp edi, ebp
mov dword ptr [esp + 020h], ebp
jg near ptr loc_700ba9
fld dword ptr [esp + 014h]
call near ptr __ftol2
movsx eax, ax
mov edx, eax
and edx, 080000001h
jns short loc_700919
dec edx
or edx, 0FFFFFFFEh
inc edx
loc_700919:
fld dword ptr [esp + 034h]
mov ebx, eax
sub ebx, edx
mov dword ptr [esp + 044h], ebx
call near ptr __ftol2
movsx eax, ax
add eax, 2
mov dword ptr [esp + 040h], eax
loc_700934:
cmp ebx, eax
mov dword ptr [esp + 014h], ebx
jg near ptr loc_700b96
mov eax, edi
cdq
sub eax, edx
mov ecx, eax
sar ecx, 1
mov dword ptr [esp + 034h], ecx
jmp short loc_700953
loc_70094f:
mov ecx, dword ptr [esp + 034h]
loc_700953:
mov eax, ebx
cdq
sub eax, edx
sar eax, 1
xor al, cl
and eax, 0Fh
test al, 1
mov dword ptr [esp + 01Ch], eax
je near ptr loc_700b77
fild dword ptr [esp + 014h]
mov bp, ax
sar bp, 1
fld st(0)
fsub dword ptr [esi + unk_c3f0e4]
fild dword ptr [esp + 024h]
fst dword ptr [esp + 018h]
fsub dword ptr [esi + _ZN12CPointLights7aLightsE]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fst dword ptr [esp + 014h]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jp near ptr loc_700b75
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_7009c2
add eax, 030h
mov edi, eax
mov edx, eax
mov ecx, eax
jmp short loc_7009cd
loc_7009c2:
mov eax, offset unk_b6f02c
mov edi, eax
mov edx, eax
mov ecx, eax
loc_7009cd:
fld st(0)
fsub dword ptr [ecx + 4]
fld st(1)
fsub dword ptr [edx + 4]
fmulp st(1), st(0)
fld dword ptr [esp + 018h]
fsub dword ptr [eax]
fld dword ptr [esp + 018h]
fsub dword ptr [edi]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fst dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_858b48]
fnstsw ax
test ah, 5
jp near ptr loc_700b75
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_87260c]
fnstsw ax
test ah, 5
jp short loc_700a19
fld dword ptr ds:[fOne]
jmp short loc_700a2f
loc_700a19:
fld dword ptr [esp + 01Ch]
fsub dword ptr ds:[unk_87260c]
fmul dword ptr ds:[unk_872608]
fsubr dword ptr ds:[fOne]
loc_700a2f:
fld dword ptr ds:[fOne]
mov eax, dword ptr [esp + 018h]
fdiv dword ptr [esp + 028h]
push 1
push 1
lea ecx, [esp + 07Ch]
push ecx
lea edx, [esp + 07Ch]
mov dword ptr [esp + 090h], eax
push edx
lea eax, [esp + 058h]
push eax
lea ecx, [esp + 098h]
push ecx
fmul dword ptr [esp + 02Ch]
fld st(0)
fmul st(0), st(1)
fsubr dword ptr ds:[fOne]
fmul st(0), st(2)
fmul dword ptr [esp + 054h]
fmul dword ptr ds:[unk_8652f8]
fstp dword ptr [esp + 028h]
fstp st(0)
fstp st(0)
fstp dword ptr [esp + 0A0h]
fld dword ptr [esp + 080h]
fadd dword ptr ds:[unk_858fa8]
fstp dword ptr [esp + 0A4h]
call near ptr _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb
add esp, 018h
test al, al
je near ptr loc_700b77
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
movsx edi, bp
mov edx, edi
imul edx, edx, 08FCh
add edx, ecx
and edx, 07FFFh
test edx, edx
mov dword ptr [esp + 01Ch], edx
push 0FFh
fild dword ptr [esp + 020h]
jge short loc_700adc
fadd qword ptr ds:[unk_872618]
loc_700adc:
fmul qword ptr ds:[unk_872600]
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 05Ch]
fstp dword ptr [esp]
fld dword ptr [esp + 01Ch]
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi + unk_c3f104]
push eax
call near ptr __ftol2
fld dword ptr [esp + 020h]
fmul dword ptr [esi + unk_c3f100]
push eax
call near ptr __ftol2
fld dword ptr [esp + 024h]
fmul dword ptr [esi + unk_c3f0fc]
push eax
call near ptr __ftol2
fld dword ptr [esp + 08Ch]
fmul dword ptr [edi*4 + unk_8d5068]
mov ecx, dword ptr [esp + 064h]
mov edx, dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858cb0]
push eax
mov eax, dword ptr [esp + 06Ch]
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [esp + 094h]
fmul dword ptr [edi*4 + unk_8d5068]
fstp dword ptr [esp]
push eax
push ecx
push edx
call near ptr _ZN7CSprite40RenderBufferedOneXLUSprite_Rotate_AspectEfffffhhhsffh
add esp, 030h
jmp short loc_700b77
loc_700b75:
fstp st(0)
loc_700b77:
mov eax, dword ptr [esp + 040h]
add ebx, 2
cmp ebx, eax
mov dword ptr [esp + 014h], ebx
jle near ptr loc_70094f
mov ebx, dword ptr [esp + 044h]
mov edi, dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 020h]
loc_700b96:
add edi, 2
cmp edi, ebp
mov dword ptr [esp + 024h], edi
jle near ptr loc_700934
jmp short loc_700ba9
loc_700ba7:
fstp st(0)
loc_700ba9:
mov eax, dword ptr [esp + 054h]
mov ecx, dword ptr ds:[_ZN12CPointLights9NumLightsE]
inc eax
add esi, 030h
cmp eax, ecx
mov dword ptr [esp + 054h], eax
jl near ptr loc_700360
loc_700bc3:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0C8h
jmp near ptr _ZN7CSprite17FlushSpriteBufferEv
loc_700bd2:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0C8h
ret
db 090h,090h,090h
.text ends
end
