.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv:near
extern __ftol2:near
extern unk_858c54:byte
extern unk_859ce0:byte
extern unk_85f414:byte
public _ZN19CAEStreamingChannel14UpdatePlayTimeEv
public loc_4f18c1
public loc_4f18f1
public loc_4f191a
public loc_4f193e
public loc_4f1954
public loc_4f1958
public loc_4f1961
public loc_4f1989
public loc_4f19a1
public loc_4f19a3
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel14UpdatePlayTimeEv:
sub esp, 010h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 060074h]
cmp eax, -3
je short loc_4f18c1
cmp eax, -1
je short loc_4f18c1
mov dword ptr [esi + 06007Ch], eax
pop esi
add esp, 010h
ret
loc_4f18c1:
push ebx
call near ptr _ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv
mov ebx, dword ptr [esi + 060088h]
mov ecx, dword ptr [esi + 06008Ch]
sub eax, ebx
sbb edx, ecx
mov dword ptr [esp + 014h], edx
jne short loc_4f18f1
cmp eax, 03E8h
jae short loc_4f18f1
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 0Ch]
pop ebx
pop esi
add esp, 010h
ret
loc_4f18f1:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push 0
lea edx, [esp + 010h]
push edx
push eax
call dword ptr [ecx + 010h]
fild dword ptr [esi + 060078h]
mov eax, dword ptr [esi + 03Ch]
fild dword ptr [esi + 03Ch]
test eax, eax
mov bl, byte ptr [esi + 067h]
jge short loc_4f191a
fadd dword ptr ds:[unk_858c54]
loc_4f191a:
fmul dword ptr ds:[unk_859ce0]
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
fld dword ptr ds:[unk_85f414]
fdiv st(0), st(1)
fstp dword ptr [esp + 8]
fild dword ptr [esp + 0Ch]
jge short loc_4f193e
fadd dword ptr ds:[unk_858c54]
loc_4f193e:
mov eax, 0AAAAAAABh
fdivrp st(1), st(0)
mul ecx
shr edx, 012h
test dl, dl
jne short loc_4f1989
test bl, bl
jne short loc_4f1958
fxch st(1)
loc_4f1954:
fsub dword ptr [esp + 8]
loc_4f1958:
fadd st(0), st(1)
call near ptr __ftol2
fstp st(0)
loc_4f1961:
mov dword ptr [esi + 06007Ch], eax
fild dword ptr [esi + 06007Ch]
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_4f19a1
fsub dword ptr [esp + 8]
call near ptr __ftol2
mov dword ptr [esi + 06007Ch], eax
jmp short loc_4f19a3
loc_4f1989:
cmp bl, 1
jne short loc_4f1954
fsub dword ptr [esp + 8]
fxch st(1)
fsub dword ptr [esp + 8]
faddp st(1), st(0)
call near ptr __ftol2
jmp short loc_4f1961
loc_4f19a1:
fstp st(0)
loc_4f19a3:
mov eax, dword ptr [esi + 06007Ch]
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and eax, ecx
mov dword ptr [esi + 06007Ch], eax
call near ptr _ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv
mov dword ptr [esi + 060088h], eax
mov dword ptr [esi + 06008Ch], edx
mov esi, dword ptr [esi + 06007Ch]
xor eax, eax
test esi, esi
setl al
pop ebx
dec eax
and eax, esi
pop esi
add esp, 010h
ret
.text ends
end
