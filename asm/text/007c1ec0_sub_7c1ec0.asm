.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?c_D3DXFloat32To16Array@@YGPAUD3DXFLOAT16@@PAU1@PBMI@Z:near
extern unk_8de5d0:byte
extern unk_8de5e0:byte
extern unk_8de5f0:byte
extern unk_8de610:byte
extern unk_8de620:byte
extern unk_8de640:byte
extern unk_8de650:byte
extern unk_8de660:byte
public sub_7c1ec0
public loc_7c1f03
public loc_7c2002
public loc_7c2022
.text segment byte public use32 'CODE'
sub_7c1ec0:
sub esp, 01Ch
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 018h], edi
mov ebp, esp
and esp, 0FFFFFFF8h
mov ecx, dword ptr [ebp + 028h]
mov eax, dword ptr [ebp + 020h]
mov edx, dword ptr [ebp + 024h]
cmp ecx, 4
jge short loc_7c1f03
cmp ecx, 0
je near ptr loc_7c2022
sub esp, 0Ch
mov dword ptr [esp], eax
mov dword ptr [esp + 4], edx
mov dword ptr [esp + 8], ecx
call near ptr ?c_D3DXFloat32To16Array@@YGPAUD3DXFLOAT16@@PAU1@PBMI@Z
jmp near ptr loc_7c2022
loc_7c1f03:
cmp ecx, 4
jl near ptr loc_7c2002
movq mm0, qword ptr [edx]
movq mm1, qword ptr [edx + 8]
movq mm6, qword ptr ds:[unk_8de5f0]
movq mm7, mm6
pand mm6, mm0
pand mm7, mm1
psrld mm6, 012h
psrld mm7, 012h
packssdw mm6, mm7
pslld mm6, 2
movq qword ptr [esp], mm6
movq mm2, qword ptr ds:[unk_8de640]
pand mm0, mm2
pand mm1, mm2
movq mm6, mm0
movq mm7, mm1
movq mm3, qword ptr ds:[unk_8de5e0]
movq mm4, mm3
movq mm5, mm3
pfcmpge mm3, mm0
movq mm2, mm3
pand mm3, mm4
pfadd mm0, mm3
pand mm2, qword ptr ds:[unk_8de650]
psubd mm0, mm2
pfcmpge mm5, mm1
movq mm3, mm5
pand mm5, mm4
pfadd mm1, mm5
pand mm3, qword ptr ds:[unk_8de650]
psubd mm1, mm3
movq mm2, mm0
movq mm3, mm1
psrld mm0, 0Dh
psrld mm1, 0Dh
movq mm4, qword ptr ds:[unk_8de610]
pand mm0, mm4
pand mm1, mm4
paddd mm0, mm2
paddd mm1, mm3
movq mm4, qword ptr ds:[unk_8de5d0]
movq mm5, mm4
pfcmpgt mm4, mm6
pfcmpgt mm5, mm7
movq mm6, qword ptr [esp]
movq mm2, qword ptr ds:[unk_8de620]
paddd mm0, mm2
paddd mm1, mm2
movq mm3, qword ptr ds:[unk_8de660]
psrld mm0, 0Dh
psrld mm1, 0Dh
pand mm0, mm4
pand mm1, mm5
pandn mm4, mm3
pandn mm5, mm3
por mm0, mm4
por mm1, mm5
packssdw mm0, mm1
por mm0, mm6
movq qword ptr [eax], mm0
lea eax, [eax + 8]
lea edx, [edx + 010h]
sub ecx, 4
jmp near ptr loc_7c1f03
loc_7c2002:
cmp ecx, 0
je short loc_7c2022
sub ecx, 4
mov edi, ecx
mov esi, ecx
imul edi, edi, 2
imul esi, esi, 4
add edx, esi
add eax, edi
mov ecx, 4
jmp near ptr loc_7c1f03
loc_7c2022:
mov esp, ebp
mov eax, dword ptr [ebp + 020h]
mov ebp, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 018h]
add esp, 01Ch
femms
ret 0Ch
.text ends
end
