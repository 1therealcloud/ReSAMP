.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CWeather4WindE:byte
extern _ZN8CWeather7WindDirE:byte
extern fOne:byte
extern gravity:byte
extern sub_72c950:near
extern unk_858b10:byte
extern unk_858b4c:byte
extern unk_858b8c:byte
extern unk_858bfc:byte
extern unk_858c54:byte
extern unk_858cc4:byte
extern unk_859f00:byte
extern unk_863988:byte
extern unk_8ccf2c:byte
extern unk_8ccf30:byte
extern windVelocY:byte
public sub_534e90
public loc_534f10
public loc_534f23
public loc_534f35
public loc_534f45
public loc_534f74
public loc_534fad
public loc_534fdc
public loc_535003
public loc_535006
public loc_535038
.text segment byte public use32 'CODE'
sub_534e90:
push ecx
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
push esi
mov esi, ecx
jne near ptr loc_535038
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne near ptr loc_535038
mov eax, dword ptr [esi + 018h]
test eax, eax
je near ptr loc_535038
mov edx, dword ptr [eax + 4]
add edx, 010h
test edx, edx
je near ptr loc_535038
fld dword ptr ds:[_ZN8CWeather4WindE]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp short loc_534f45
fld dword ptr ds:[_ZN8CWeather4WindE]
add ecx, esi
fcomp dword ptr ds:[unk_858cc4]
and ecx, 0FFFh
fnstsw ax
test ah, 5
lea eax, [edx + 020h]
jp short loc_534f23
test ecx, ecx
mov dword ptr [esp + 4], ecx
fild dword ptr [esp + 4]
jge short loc_534f10
fadd dword ptr ds:[unk_858c54]
loc_534f10:
fmul dword ptr ds:[unk_863988]
fsin
fmul dword ptr ds:[unk_858b4c]
jmp near ptr loc_534fad
loc_534f23:
test ecx, ecx
mov dword ptr [esp + 4], ecx
fild dword ptr [esp + 4]
jge short loc_534f35
fadd dword ptr ds:[unk_858c54]
loc_534f35:
fmul dword ptr ds:[unk_863988]
fsin
fmul dword ptr ds:[gravity]
jmp short loc_534fad
loc_534f45:
xor eax, eax
mov ax, word ptr [esi + 020h]
shl ecx, 3
add eax, ecx
and eax, 0FFFFh
mov ecx, eax
shr ecx, 0Ch
and eax, 0FFFh
and ecx, 0Fh
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_534f74
fadd dword ptr ds:[unk_858c54]
loc_534f74:
fmul dword ptr ds:[unk_858bfc]
inc ecx
fld dword ptr ds:[fOne]
lea eax, [edx + 020h]
fsub st(0), st(1)
fmul dword ptr [ecx*4 + unk_8ccf2c]
fxch st(1)
and ecx, 0Fh
fmul dword ptr [ecx*4 + unk_8ccf30]
faddp st(1), st(0)
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[_ZN8CWeather4WindE]
fmul dword ptr ds:[unk_859f00]
loc_534fad:
fstp dword ptr [eax]
movsx ecx, word ptr [esi + 022h]
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movzx ecx, word ptr [ecx + 012h]
and ecx, 07800h
cmp ecx, 01000h
jne short loc_534fdc
fld dword ptr ds:[_ZN8CWeather4WindE]
fmul dword ptr ds:[unk_858b10]
fadd dword ptr [eax]
fstp dword ptr [eax]
loc_534fdc:
lea ecx, [edx + 024h]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
fld dword ptr ds:[_ZN8CWeather7WindDirE]
fmul dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr ds:[windVelocY]
fmul dword ptr [ecx]
fstp dword ptr [ecx]
mov edx, dword ptr [esi + 014h]
test edx, edx
je short loc_535003
add edx, 030h
jmp short loc_535006
loc_535003:
lea edx, [esi + 4]
loc_535006:
push ecx
mov ecx, dword ptr [edx]
push eax
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
call near ptr sub_72c950
mov esi, dword ptr [esi + 018h]
add esp, 014h
test esi, esi
je short loc_535038
mov eax, dword ptr [esi + 4]
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_535038:
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
