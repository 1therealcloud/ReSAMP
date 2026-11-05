.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z15FindPlayerSpeedi:near
extern _ZN12CPostEffects28ImmediateModeRenderStatesSetEv:near
extern _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv:near
extern _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv:near
extern _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CClouds5ms_vcE:byte
extern fZero:byte
extern unk_858970:byte
extern unk_858b8c:byte
extern unk_858c84:byte
extern unk_858cb0:byte
extern unk_8595ec:byte
extern unk_859934:byte
extern unk_85f0a0:byte
extern unk_862d68:byte
extern unk_863204:byte
extern unk_b7c4ca:byte
extern unk_b7c4cc:byte
extern unk_b7c4ce:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c402dc:byte
extern unk_c402e4:byte
public _ZN12CPostEffects3FogEv
public loc_704217
public loc_70423a
public loc_704291
public loc_704330
.text segment byte public use32 'CODE'
_ZN12CPostEffects3FogEv:
sub esp, 028h
mov eax, dword ptr ds:[_ZN7CClouds5ms_vcE]
mov ecx, dword ptr [eax]
mov dword ptr [esp + 014h], ecx
call near ptr _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv
call near ptr _ZN12CPostEffects28ImmediateModeRenderStatesSetEv
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [edx + 020h]
fild dword ptr ds:[unk_c17044]
fld dword ptr ds:[unk_858b8c]
push -1
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fild dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_858b8c]
fmul st(0), st(1)
fstp dword ptr [esp + 0Ch]
fxch st(1)
fmul dword ptr ds:[unk_862d68]
fstp dword ptr [esp + 018h]
fmul dword ptr ds:[unk_862d68]
fstp dword ptr [esp + 014h]
call near ptr _Z15FindPlayerSpeedi
fld dword ptr [eax + 8]
add esp, 0Ch
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_859934]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858c84]
fnstsw ax
test ah, 041h
jne short loc_704217
fadd dword ptr ds:[unk_c402e4]
fst dword ptr ds:[unk_c402e4]
fcomp dword ptr ds:[unk_858970]
fnstsw ax
test ah, 041h
jne short loc_70423a
mov dword ptr ds:[unk_c402e4], 043200000h
jmp short loc_70423a
loc_704217:
fsubr dword ptr ds:[unk_c402e4]
fst dword ptr ds:[unk_c402e4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_70423a
mov dword ptr ds:[unk_c402e4], 0
loc_70423a:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
push ebx
fmul dword ptr ds:[unk_858b8c]
movzx ebx, word ptr ds:[unk_b7c4cc]
push ebp
movzx ebp, word ptr ds:[unk_b7c4ce]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
push esi
xor esi, esi
push edi
movzx edi, word ptr ds:[unk_b7c4ca]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 020h], esi
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 02Ch]
loc_704291:
fild dword ptr [esp + 020h]
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_863204]
push eax
push 0Bh
push ebp
fadd dword ptr ds:[unk_c402dc]
push ebx
push edi
push ecx
fmul dword ptr ds:[unk_8595ec]
push edx
sub esp, 8
fld st(0)
fsin
fld dword ptr [esp + 054h]
fadd dword ptr ds:[unk_c402e4]
fmulp st(1), st(0)
fadd dword ptr [esp + 034h]
fsub dword ptr [esp + 04Ch]
fstp dword ptr [esp + 4]
fcos
fld dword ptr [esp + 058h]
fadd dword ptr ds:[unk_c402e4]
fmulp st(1), st(0)
fadd dword ptr [esp + 038h]
fsub dword ptr [esp + 050h]
fstp dword ptr [esp]
call near ptr _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster
add esp, 024h
inc esi
cmp esi, 0Ah
mov dword ptr [esp + 020h], esi
jl short loc_704291
fld dword ptr [esp + 010h]
xor esi, esi
fmul dword ptr ds:[unk_858cb0]
mov dword ptr [esp + 020h], esi
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858cb0]
fstp dword ptr [esp + 030h]
jmp short loc_704330
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_704330:
fild dword ptr [esp + 020h]
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_863204]
push eax
push 0Bh
push ebp
fadd dword ptr ds:[unk_c402dc]
push ebx
push edi
push ecx
fchs
fmul dword ptr ds:[unk_8595ec]
push edx
sub esp, 8
fld st(0)
fsin
fld dword ptr [esp + 058h]
fadd dword ptr ds:[unk_c402e4]
fmulp st(1), st(0)
fadd dword ptr [esp + 034h]
fsub dword ptr [esp + 04Ch]
fstp dword ptr [esp + 4]
fcos
fld dword ptr [esp + 054h]
fadd dword ptr ds:[unk_c402e4]
fmulp st(1), st(0)
fadd dword ptr [esp + 038h]
fsub dword ptr [esp + 050h]
fstp dword ptr [esp]
call near ptr _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster
add esp, 024h
inc esi
cmp esi, 0Ah
mov dword ptr [esp + 020h], esi
jl short loc_704330
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
pop edi
fmul dword ptr ds:[unk_85f0a0]
pop esi
pop ebp
pop ebx
fadd dword ptr ds:[unk_c402dc]
fstp dword ptr ds:[unk_c402dc]
add esp, 028h
jmp near ptr _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
