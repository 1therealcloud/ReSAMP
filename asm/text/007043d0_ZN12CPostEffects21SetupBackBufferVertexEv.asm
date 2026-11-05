.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _RwEngineInstance:byte
extern _Z14RwRasterCreateiiii:near
extern _Z15RwRasterDestroyP8RwRaster:near
extern _ZN12CPostEffects14HeatHazeFXInitEv:near
extern _ZN12CPostEffects18pRasterFrontBufferE:byte
extern _ZN12CPostEffects34ImmediateModeFilterStuffInitializeEv:near
extern __ftol2:near
extern _pow:near
extern _printf:near
extern aErrorSubraster:byte
extern fOne:byte
extern unk_858b8c:byte
extern unk_86f990:byte
extern unk_c400d8:byte
extern unk_c400dc:byte
extern unk_c400e0:byte
extern unk_c400e4:byte
extern unk_c400ec:byte
extern unk_c400f0:byte
extern unk_c400f4:byte
extern unk_c400f8:byte
extern unk_c400fc:byte
extern unk_c40100:byte
extern unk_c40108:byte
extern unk_c4010c:byte
extern unk_c40110:byte
extern unk_c40114:byte
extern unk_c40118:byte
extern unk_c4011c:byte
extern unk_c40124:byte
extern unk_c40128:byte
extern unk_c4012c:byte
extern unk_c40130:byte
extern unk_c40134:byte
extern unk_c40138:byte
extern unk_c40140:byte
extern unk_c40144:byte
public _ZN12CPostEffects21SetupBackBufferVertexEv
public loc_704483
public loc_704496
public loc_7044d6
public loc_704626
.text segment byte public use32 'CODE'
_ZN12CPostEffects21SetupBackBufferVertexEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 020h
fldln2
mov eax, dword ptr ds:[Camera]
fld qword ptr ds:[unk_86f990]
mov eax, dword ptr [eax + 060h]
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [esp + 018h], ecx
mov edx, dword ptr [eax + 010h]
fyl2x
push esi
push edi
mov dword ptr [esp + 024h], edx
fstp qword ptr [esp + 010h]
fldln2
fild dword ptr [esp + 020h]
fyl2x
fdiv qword ptr [esp + 010h]
call near ptr __ftol2
inc eax
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
sub esp, 8
fstp qword ptr [esp]
push 040000000h
push 0
call near ptr _pow
call near ptr __ftol2
fldln2
fild dword ptr [esp + 034h]
mov esi, eax
mov dword ptr [esp + 030h], esi
fyl2x
fdiv qword ptr [esp + 020h]
call near ptr __ftol2
inc eax
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
add esp, 8
fstp qword ptr [esp]
push 040000000h
push 0
call near ptr _pow
add esp, 010h
call near ptr __ftol2
mov edi, eax
mov eax, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
test eax, eax
mov dword ptr [esp + 024h], edi
je short loc_704496
cmp esi, dword ptr [eax + 0Ch]
jne short loc_704483
cmp edi, dword ptr [eax + 010h]
je short loc_7044d6
loc_704483:
push eax
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
mov dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE], 0
loc_704496:
mov eax, dword ptr ds:[Camera]
mov ecx, dword ptr [eax + 060h]
mov edx, dword ptr [ecx + 014h]
push 5
push edx
push edi
push esi
call near ptr _Z14RwRasterCreateiiii
add esp, 010h
test eax, eax
mov dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE], eax
jne short loc_7044d6
push offset aErrorSubraster
call near ptr _printf
mov eax, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
push eax
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 8
xor eax, eax
mov dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE], eax
loc_7044d6:
test eax, eax
fild dword ptr [esp + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr ds:[unk_c400d8], 0
fst dword ptr [esp + 0Ch]
mov dword ptr ds:[unk_c400dc], 0
fild dword ptr [esp + 024h]
mov edx, dword ptr [ecx + 018h]
mov dword ptr ds:[unk_c400e0], edx
mov edx, dword ptr ds:[Camera]
fst dword ptr [esp + 8]
fld dword ptr ds:[unk_858b8c]
fadd st(0), st(1)
fdiv dword ptr [esp + 8]
fld dword ptr ds:[unk_858b8c]
fdiv dword ptr [esp + 8]
fst dword ptr [esp + 010h]
fld st(3)
fadd dword ptr ds:[unk_858b8c]
fdiv dword ptr [esp + 0Ch]
fst dword ptr [esp + 8]
fld dword ptr ds:[unk_858b8c]
fdiv dword ptr [esp + 0Ch]
fld dword ptr ds:[fOne]
fdiv dword ptr [edx + 080h]
mov dword ptr ds:[unk_c400f4], 0
fstp dword ptr ds:[unk_c400e4]
fst dword ptr ds:[unk_c400ec]
fxch st(2)
fstp dword ptr ds:[unk_c400f0]
fld st(3)
fstp dword ptr ds:[unk_c400f8]
mov esi, dword ptr [ecx + 018h]
fld dword ptr ds:[fOne]
mov dword ptr ds:[unk_c400fc], esi
fdiv dword ptr [edx + 080h]
fstp dword ptr ds:[unk_c40100]
fxch st(1)
fstp dword ptr ds:[unk_c40108]
fld st(1)
fstp dword ptr ds:[unk_c4010c]
fld st(3)
fstp dword ptr ds:[unk_c40110]
fxch st(2)
fstp dword ptr ds:[unk_c40114]
fld dword ptr ds:[fOne]
mov esi, dword ptr [ecx + 018h]
mov dword ptr ds:[unk_c40118], esi
fdiv dword ptr [edx + 080h]
mov dword ptr ds:[unk_c40130], 0
fstp dword ptr ds:[unk_c4011c]
fxch st(1)
fstp dword ptr ds:[unk_c40124]
fstp dword ptr ds:[unk_c40128]
fstp dword ptr ds:[unk_c4012c]
mov ecx, dword ptr [ecx + 018h]
fld dword ptr ds:[fOne]
mov dword ptr ds:[unk_c40134], ecx
fdiv dword ptr [edx + 080h]
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 010h]
mov dword ptr ds:[unk_c40140], edx
mov dword ptr ds:[unk_c40144], ecx
fstp dword ptr ds:[unk_c40138]
je short loc_704626
call near ptr _ZN12CPostEffects34ImmediateModeFilterStuffInitializeEv
call near ptr _ZN12CPostEffects14HeatHazeFXInitEv
loc_704626:
pop edi
pop esi
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h
.text ends
end
