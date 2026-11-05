.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern __ftol2:near
extern fOne:byte
extern unk_858b40:byte
extern unk_858c48:byte
public D3D9GetTransScaleVector
public loc_5d8508
public loc_5d850c
.text segment byte public use32 'CODE'
D3D9GetTransScaleVector:
sub esp, 018h
movsx edx, byte ptr [eax + 2]
movsx eax, byte ptr [eax + 3]
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
mov eax, dword ptr [ecx + 03Ch]
test eax, eax
fmul dword ptr ds:[unk_858c48]
fmul dword ptr ds:[unk_858b40]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c48]
fmul dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 4]
je short loc_5d8508
mov ecx, dword ptr [eax + 4]
push ecx
jmp short loc_5d850c
loc_5d8508:
mov edx, dword ptr [ecx + 4]
push edx
loc_5d850c:
call near ptr _Z13RwFrameGetLTMP7RwFrame
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 4]
add eax, 030h
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
add esp, 4
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
call near ptr __ftol2
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fsubr dword ptr [esp + 0Ch]
fmul st(0), st(1)
fchs
fstp dword ptr [esi]
fstp st(0)
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 4]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
call near ptr __ftol2
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
mov eax, 1
fmul dword ptr [esp + 4]
fsubr dword ptr [esp + 010h]
fmul st(0), st(1)
fchs
fstp dword ptr [esi + 4]
fstp st(0)
add esp, 018h
ret
db 090h
.text ends
end
