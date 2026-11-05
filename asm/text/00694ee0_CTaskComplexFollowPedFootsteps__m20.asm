.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_870c20:byte
public CTaskComplexFollowPedFootsteps__m20
public loc_694f0c
public loc_694f36
public loc_694f4c
public loc_694f58
public loc_694f6e
public loc_694f7f
public loc_694f8e
public loc_694f91
public loc_694fd6
public loc_694fe5
.text segment byte public use32 'CODE'
CTaskComplexFollowPedFootsteps__m20:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push edi
je short loc_694f36
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 01F4h
jg short loc_694f4c
je near ptr loc_694fe5
sub eax, 0C8h
je short loc_694f36
sub eax, 3
jne short loc_694f58
loc_694f0c:
mov eax, dword ptr [esi + 018h]
test eax, eax
je near ptr loc_694fe5
cmp dword ptr [eax], 0
je near ptr loc_694fe5
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esi]
push eax
push 0384h
mov ecx, esi
call dword ptr [edx + 02Ch]
pop edi
pop esi
ret 4
loc_694f36:
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi]
push ecx
push 0516h
mov ecx, esi
call dword ptr [eax + 02Ch]
pop edi
pop esi
ret 4
loc_694f4c:
sub eax, 0384h
je short loc_694f0c
sub eax, 7
je short loc_694f6e
loc_694f58:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esi]
push eax
push 0516h
mov ecx, esi
call dword ptr [edx + 02Ch]
pop edi
pop esi
ret 4
loc_694f6e:
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_694f7f
lea edx, [edi + 4]
loc_694f7f:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_694f8e
lea eax, [ecx + 030h]
jmp short loc_694f91
loc_694f8e:
add eax, 4
loc_694f91:
fld dword ptr [eax]
mov ecx, esi
fsub dword ptr [edx]
push edi
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_870c20]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_694fd6
mov edx, dword ptr [esi]
push 038Bh
call dword ptr [edx + 02Ch]
pop edi
pop esi
ret 4
loc_694fd6:
mov eax, dword ptr [esi]
push 0CBh
call dword ptr [eax + 02Ch]
pop edi
pop esi
ret 4
loc_694fe5:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esi]
push eax
push 0CBh
mov ecx, esi
call dword ptr [edx + 02Ch]
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
