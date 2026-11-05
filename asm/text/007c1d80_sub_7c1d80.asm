.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?c_D3DXFloat16To32Array@@YGPAMPAMPBUD3DXFLOAT16@@I@Z:near
extern unk_8de580:byte
extern unk_8de590:byte
extern unk_8de5a0:byte
extern unk_8de5b0:byte
extern unk_8de5c0:byte
public sub_7c1d80
public loc_7c1dbf
public loc_7c1e72
public loc_7c1e92
.text segment byte public use32 'CODE'
sub_7c1d80:
sub esp, 0Ch
mov dword ptr [esp], ebp
mov dword ptr [esp + 4], esi
mov dword ptr [esp + 8], edi
mov ebp, esp
mov ecx, dword ptr [ebp + 018h]
mov eax, dword ptr [ebp + 010h]
mov edx, dword ptr [ebp + 014h]
cmp ecx, 4
jge short loc_7c1dbf
cmp ecx, 0
je near ptr loc_7c1e92
sub esp, 0Ch
mov dword ptr [esp], eax
mov dword ptr [esp + 4], edx
mov dword ptr [esp + 8], ecx
call near ptr ?c_D3DXFloat16To32Array@@YGPAMPAMPBUD3DXFLOAT16@@I@Z
jmp near ptr loc_7c1e92
loc_7c1dbf:
cmp ecx, 4
jl near ptr loc_7c1e72
movd mm0, dword ptr [edx]
movd mm1, dword ptr [edx + 4]
pxor mm6, mm6
movq mm7, qword ptr ds:[unk_8de580]
punpcklwd mm0, mm6
punpcklwd mm1, mm6
movq mm2, mm0
movq mm3, mm0
movq mm4, mm1
movq mm5, mm1
pand mm0, mm7
pand mm1, mm7
movq mm7, qword ptr ds:[unk_8de590]
pcmpeqd mm0, mm6
pcmpeqd mm1, mm6
movq mm6, qword ptr ds:[unk_8de5a0]
pand mm2, mm6
pand mm4, mm6
pxor mm3, mm2
pxor mm5, mm4
paddd mm3, mm7
paddd mm5, mm7
movq mm6, mm0
movq mm7, mm1
pand mm0, qword ptr ds:[unk_8de5b0]
pand mm1, qword ptr ds:[unk_8de5b0]
paddd mm3, mm0
paddd mm5, mm1
pand mm6, qword ptr ds:[unk_8de5c0]
pand mm7, qword ptr ds:[unk_8de5c0]
pslld mm2, 010h
pslld mm4, 010h
pslld mm3, 0Dh
pslld mm5, 0Dh
pfsub mm3, mm6
pfsub mm5, mm7
por mm3, mm2
por mm5, mm4
movq qword ptr [eax], mm3
movq qword ptr [eax + 8], mm5
lea eax, [eax + 010h]
lea edx, [edx + 8]
sub ecx, 4
jmp near ptr loc_7c1dbf
loc_7c1e72:
cmp ecx, 0
je short loc_7c1e92
sub ecx, 4
mov edi, ecx
mov esi, ecx
imul edi, edi, 4
imul esi, esi, 2
add edx, esi
add eax, edi
mov ecx, 4
jmp near ptr loc_7c1dbf
loc_7c1e92:
mov esp, ebp
mov eax, dword ptr [ebp + 010h]
mov ebp, dword ptr [esp]
mov esi, dword ptr [esp + 4]
mov edi, dword ptr [esp + 8]
add esp, 0Ch
femms
ret 0Ch
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
.text ends
end
