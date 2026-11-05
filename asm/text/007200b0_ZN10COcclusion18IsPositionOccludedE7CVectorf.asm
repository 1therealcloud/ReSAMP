.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15CalcScreenCoorsRK7CVectorPS_PfS3_:near
extern _ZN15CActiveOccluder21IsPointBehindOccluderE7CVectorf:near
extern _ZN15CActiveOccluder26IsPointWithinOcclusionAreaEfff:near
extern unk_c73cc0:byte
extern unk_c78610:byte
public _ZN10COcclusion18IsPositionOccludedE7CVectorf
public loc_720115
public loc_720119
public loc_720141
public loc_720193
public loc_7201a3
public loc_7201ad
.text segment byte public use32 'CODE'
_ZN10COcclusion18IsPositionOccludedE7CVectorf:
mov eax, dword ptr ds:[unk_c73cc0]
sub esp, 024h
test eax, eax
push ebx
push ebp
push esi
push edi
je near ptr loc_7201a3
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 040h]
mov ebp, dword ptr [esp + 038h]
lea edx, [esp + 014h]
push edx
mov dword ptr [esp + 024h], eax
lea eax, [esp + 014h]
mov dword ptr [esp + 028h], ecx
push eax
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 028h]
push edx
mov dword ptr [esp + 02Ch], ebp
call near ptr _Z15CalcScreenCoorsRK7CVectorPS_PfS3_
add esp, 010h
test al, al
je near ptr loc_7201a3
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_720115
fld dword ptr [esp + 010h]
jmp short loc_720119
loc_720115:
fld dword ptr [esp + 014h]
loc_720119:
fmul dword ptr [esp + 044h]
mov eax, dword ptr ds:[unk_c73cc0]
xor edi, edi
test eax, eax
fstp dword ptr [esp + 018h]
jle short loc_7201a3
fld dword ptr [esp + 030h]
mov ebx, dword ptr [esp + 044h]
fsub dword ptr [esp + 044h]
mov esi, offset unk_c78610
fstp dword ptr [esp + 010h]
loc_720141:
movsx eax, word ptr [esi + 078h]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_720193
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 028h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN15CActiveOccluder26IsPointWithinOcclusionAreaEfff
test al, al
je short loc_720193
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 040h]
push ebx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN15CActiveOccluder21IsPointBehindOccluderE7CVectorf
test al, al
jne short loc_7201ad
loc_720193:
mov eax, dword ptr ds:[unk_c73cc0]
inc edi
add esi, 0ACh
cmp edi, eax
jl short loc_720141
loc_7201a3:
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_7201ad:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
