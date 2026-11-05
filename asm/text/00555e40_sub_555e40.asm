.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRopes6aRopesE:byte
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern unk_863e28:byte
extern unk_863e2c:byte
extern unk_b768bc:byte
extern unk_b768c0:byte
extern unk_b76a38:byte
extern unk_b76bb8:byte
extern unk_b784f8:byte
public sub_555e40
public loc_555e50
public loc_555e5b
public loc_555e6f
public loc_555e8c
public loc_555ea3
public loc_555f6d
.text segment byte public use32 'CODE'
sub_555e40:
mov ecx, dword ptr [esp + 4]
sub esp, 028h
push esi
xor esi, esi
mov eax, offset unk_b76bb8
nop
loc_555e50:
mov dl, byte ptr [eax + 025h]
test dl, dl
je short loc_555e5b
cmp dword ptr [eax], ecx
je short loc_555e6f
loc_555e5b:
add eax, 0328h
inc esi
cmp eax, offset unk_b784f8
jl short loc_555e50
xor al, al
pop esi
add esp, 028h
ret
loc_555e6f:
fld dword ptr [esp + 034h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_555e8c
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_555ea3
loc_555e8c:
fld dword ptr ds:[unk_863e2c]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_555ea3
fstp st(0)
fld dword ptr ds:[unk_863e2c]
loc_555ea3:
fmul dword ptr ds:[unk_863e28]
fld st(0)
call near ptr __ftol2
mov dword ptr [esp + 4], eax
fisub dword ptr [esp + 4]
mov ecx, esi
lea edx, [eax + eax*2 + 3]
imul ecx, ecx, 0328h
fld st(0)
lea edx, [ecx + edx*4]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4 + _ZN6CRopes6aRopesE]
fmul dword ptr [edx + _ZN6CRopes6aRopesE]
mov ecx, dword ptr [esp + 038h]
fld st(1)
fmul dword ptr [edx + unk_b768bc]
fstp dword ptr [esp + 024h]
fld st(1)
fmul dword ptr [edx + unk_b768c0]
fstp dword ptr [esp + 028h]
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [esp + 8]
fld st(0)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 0Ch]
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 8]
fadd st(0), st(1)
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx], eax
fstp st(0)
fstp st(0)
fld dword ptr [esp + 0Ch]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 018h]
fadd dword ptr [esp + 028h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 03Ch]
test eax, eax
je short loc_555f6d
lea ecx, [edx + unk_b76a38]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], ecx
loc_555f6d:
mov al, 1
pop esi
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
