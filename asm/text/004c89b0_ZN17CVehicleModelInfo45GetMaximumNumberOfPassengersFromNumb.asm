.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern fZero:byte
extern unk_c2b9dc:byte
public _ZN17CVehicleModelInfo45GetMaximumNumberOfPassengersFromNumberOfDoorsEi
public loc_4c89d7
public loc_4c89df
public loc_4c89eb
public loc_4c8a15
public loc_4c8a31
public loc_4c8a6a
public loc_4c8a75
public loc_4c8a7c
public loc_4c8ad1
public loc_4c8aeb
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo45GetMaximumNumberOfPassengersFromNumberOfDoorsEi:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
mov edx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movzx eax, byte ptr [edx + 04Ah]
imul eax, eax, 0E0h
push edi
mov edi, dword ptr [edx + 03Ch]
add eax, offset unk_c2b9dc
cmp edi, 5
jne short loc_4c89df
loc_4c89d7:
pop edi
xor eax, eax
pop esi
add esp, 0Ch
ret
loc_4c89df:
cmp edi, 0Bh
je short loc_4c89d7
cmp esi, -1
jne short loc_4c8a15
mov cl, 3
loc_4c89eb:
mov edx, dword ptr [eax + 0CCh]
test dh, 2
je near ptr loc_4c8ad1
movzx eax, cl
sub eax, 2
cdq
sub eax, edx
sar eax, 1
xor ecx, ecx
test eax, eax
setl cl
pop edi
pop esi
dec ecx
and eax, ecx
add esp, 0Ch
ret
loc_4c8a15:
cmp esi, 0197h
je short loc_4c8a75
cmp esi, 01FCh
je short loc_4c8a75
cmp esi, 01A9h
jne short loc_4c8a31
mov cl, 1
jmp short loc_4c89eb
loc_4c8a31:
mov cl, byte ptr [edx + 04Ch]
test cl, cl
jne short loc_4c89eb
cmp edi, 9
je short loc_4c8a7c
cmp edi, 0Ah
je short loc_4c8a7c
cmp edi, 2
je short loc_4c8a7c
mov ecx, dword ptr [eax + 0CCh]
test ch, 2
jne short loc_4c8a7c
cmp esi, 01B9h
je near ptr loc_4c89d7
cmp esi, 0234h
je near ptr loc_4c89d7
loc_4c8a6a:
pop edi
mov eax, 1
pop esi
add esp, 0Ch
ret
loc_4c8a75:
mov cl, 2
jmp near ptr loc_4c89eb
loc_4c8a7c:
mov eax, dword ptr [edx + 05Ch]
add eax, 03Ch
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], ecx
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 0Ch], edx
fnstsw ax
test ah, 044h
jp short loc_4c8a6a
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4c8a6a
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4c8a6a
pop edi
xor eax, eax
pop esi
add esp, 0Ch
ret
loc_4c8ad1:
cmp esi, 01B5h
je short loc_4c8aeb
cmp esi, 01AFh
je short loc_4c8aeb
movzx eax, cl
pop edi
dec eax
pop esi
add esp, 0Ch
ret
loc_4c8aeb:
pop edi
mov eax, 8
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
