.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv:near
extern __CIpow:near
extern __ftol2:near
extern fOne:byte
extern g_blendDistInv_:byte
extern g_blendDist_:byte
extern g_numSoundChannelsUsed:byte
extern unk_858628:byte
extern unk_858c54:byte
extern unk_858c58:byte
extern unk_859ea8:byte
public _ZN19CAESmoothFadeThread7ServiceEv
public loc_4eed3b
public loc_4eed40
public loc_4eedb8
public loc_4eeddc
public loc_4eedf0
public loc_4eee1c
public loc_4eee4f
public loc_4eee66
public loc_4eee6b
.text segment byte public use32 'CODE'
_ZN19CAESmoothFadeThread7ServiceEv:
sub esp, 014h
push ebx
push ebp
push esi
push edi
mov edi, ecx
xor ebx, ebx
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 010h], ebx
call near ptr _ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv
mov dword ptr [edi + 0810h], eax
lea esi, [edi + 8]
mov dword ptr [esp + 018h], 040h
jmp short loc_4eed40
loc_4eed3b:
mov edi, dword ptr [esp + 01Ch]
nop
loc_4eed40:
mov eax, dword ptr [esi + 018h]
cmp eax, 1
jne near ptr loc_4eee4f
mov ebp, dword ptr [esi]
cmp ebp, ebx
je near ptr loc_4eee4f
mov edi, dword ptr [edi + 0810h]
mov eax, dword ptr [esi + 01Ch]
cmp edi, eax
jb near ptr loc_4eee6b
sub edi, eax
movzx eax, word ptr [esi + 016h]
cmp edi, eax
mov dword ptr [esp + 014h], eax
jb short loc_4eedf0
mov eax, dword ptr [ebp]
lea ecx, [esp + 010h]
push ecx
push ebp
call dword ptr [eax + 018h]
fild dword ptr [esp + 010h]
cmp byte ptr [esi + 014h], bl
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esp + 014h]
jne short loc_4eedb8
fld dword ptr [esp + 014h]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 044h
jnp short loc_4eedb8
fld dword ptr [esp + 014h]
fsub dword ptr [esi + 010h]
fabs
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp short loc_4eeddc
loc_4eedb8:
fld dword ptr [esi + 8]
mov edi, dword ptr [esi]
fmul dword ptr ds:[unk_858628]
mov ebp, dword ptr [edi]
call near ptr __ftol2
push eax
push edi
call dword ptr [ebp + 03Ch]
cmp byte ptr [esi + 014h], bl
je short loc_4eeddc
mov eax, dword ptr [esi]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 048h]
loc_4eeddc:
dec dword ptr ds:[g_numSoundChannelsUsed]
mov eax, dword ptr [esi]
cmp eax, ebx
je short loc_4eee66
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
jmp short loc_4eee66
loc_4eedf0:
fld qword ptr ds:[unk_859ea8]
fld dword ptr [esi + 0Ch]
fmul dword ptr ds:[g_blendDistInv_]
call near ptr __CIpow
test edi, edi
fsub dword ptr ds:[fOne]
mov dword ptr [esp + 020h], edi
fild dword ptr [esp + 020h]
jge short loc_4eee1c
fadd dword ptr ds:[unk_858c54]
loc_4eee1c:
fidiv dword ptr [esp + 014h]
fmulp st(1), st(0)
fadd dword ptr ds:[fOne]
fldlg2
fxch st(1)
fyl2x
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr [esi + 4]
fst dword ptr [esi + 010h]
mov edi, dword ptr [ebp]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
push eax
push ebp
call dword ptr [edi + 03Ch]
jmp short loc_4eee6b
loc_4eee4f:
cmp eax, 2
jne short loc_4eee6b
dec dword ptr ds:[g_numSoundChannelsUsed]
mov eax, dword ptr [esi]
cmp eax, ebx
je short loc_4eee66
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_4eee66:
mov dword ptr [esi], ebx
mov dword ptr [esi + 018h], ebx
loc_4eee6b:
mov eax, dword ptr [esp + 018h]
add esi, 020h
dec eax
mov dword ptr [esp + 018h], eax
jne near ptr loc_4eed3b
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
