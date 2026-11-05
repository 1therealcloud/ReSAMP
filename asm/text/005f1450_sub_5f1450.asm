.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_5f1450
public loc_5f1461
public loc_5f1470
public loc_5f147f
public loc_5f14da
public loc_5f14ee
.text segment byte public use32 'CODE'
sub_5f1450:
mov edx, dword ptr [esp + 4]
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov ebx, 4
loc_5f1461:
lea eax, [ebx - 1]
and eax, 080000003h
jns short loc_5f1470
dec eax
or eax, 0FFFFFFFCh
inc eax
loc_5f1470:
mov ecx, ebx
and ecx, 080000003h
jns short loc_5f147f
dec ecx
or ecx, 0FFFFFFFCh
inc ecx
loc_5f147f:
lea esi, [eax + eax*2]
fld dword ptr [ebp + esi*4 + 4]
lea esi, [ebp + esi*4]
fmul dword ptr [edx + 4]
lea edi, [ecx + ecx*2]
fld dword ptr [esi + 8]
lea edi, [ebp + edi*4]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fld dword ptr [edx]
fmul dword ptr [esi]
mov esi, dword ptr [esp + 01Ch]
faddp st(1), st(0)
fadd dword ptr [esi + eax*4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_5f14da
fld dword ptr [edi + 4]
fmul dword ptr [edx + 4]
fld dword ptr [edi + 8]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fld dword ptr [edx]
fmul dword ptr [edi]
faddp st(1), st(0)
fadd dword ptr [esi + ecx*4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_5f14ee
loc_5f14da:
inc ebx
lea eax, [ebx - 4]
cmp eax, 4
jl near ptr loc_5f1461
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_5f14ee:
pop edi
pop esi
pop ebp
mov eax, ecx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
