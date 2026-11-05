.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _miFireHydrant:byte
extern unk_858c20:byte
extern unk_858f34:byte
extern unk_8595f0:byte
public sub_5a1b60
public loc_5a1b70
public loc_5a1b83
public loc_5a1bb1
public loc_5a1bf7
public loc_5a1bf9
.text segment byte public use32 'CODE'
sub_5a1b60:
push edi
mov edi, ecx
cmp byte ptr [edi + 013Ch], 2
jne short loc_5a1b70
xor al, al
pop edi
ret
loc_5a1b70:
movsx eax, word ptr [edi + 022h]
movzx ecx, word ptr ds:[_miFireHydrant]
cmp eax, ecx
jne short loc_5a1b83
mov al, 1
pop edi
ret
loc_5a1b83:
push esi
mov esi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
test eax, eax
je short loc_5a1bb1
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
xor ecx, ecx
mov cx, word ptr [eax + 012h]
and ecx, 07800h
cmp ecx, 05800h
je short loc_5a1bf9
loc_5a1bb1:
movsx edx, word ptr [edi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
fld dword ptr [eax + 014h]
fsub dword ptr [eax + 8]
fcom dword ptr ds:[unk_8595f0]
fnstsw ax
test ah, 5
jp short loc_5a1bf7
fcomp dword ptr ds:[unk_858f34]
fnstsw ax
test ah, 041h
jne short loc_5a1bf9
mov ecx, dword ptr [edi + 014h]
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 041h
jne short loc_5a1bf9
pop esi
mov al, 1
pop edi
ret
loc_5a1bf7:
fstp st(0)
loc_5a1bf9:
pop esi
xor al, al
pop edi
ret
db 090h,090h
.text ends
end
