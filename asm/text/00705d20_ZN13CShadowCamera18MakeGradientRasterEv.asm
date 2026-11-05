.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z19RwCameraBeginUpdateP8RwCamera:near
extern __ftol2:near
extern _im2DRenderLine:near
extern fOne:byte
extern unk_8d5218:byte
extern unk_8d521c:byte
public _ZN13CShadowCamera18MakeGradientRasterEv
public loc_705d31
public loc_705d6c
public loc_705e10
public loc_705e9a
public loc_705edd
.text segment byte public use32 'CODE'
_ZN13CShadowCamera18MakeGradientRasterEv:
sub esp, 054h
mov eax, dword ptr [ecx]
test eax, eax
mov dword ptr [esp + 018h], ecx
jne short loc_705d31
add esp, 054h
ret
loc_705d31:
fld dword ptr [eax + 080h]
mov ecx, dword ptr ds:[_RwEngineInstance]
fdivr dword ptr ds:[fOne]
push ebx
push ebp
mov ebp, dword ptr [eax + 060h]
mov ebx, dword ptr [ebp + 0Ch]
push edi
mov edi, dword ptr [ebp + 010h]
cmp edi, 1
mov dword ptr [esp + 0Ch], edi
fstp dword ptr [esp + 014h]
fld dword ptr [ecx + 018h]
fstp dword ptr [esp + 010h]
jge short loc_705d6c
pop edi
pop ebp
xor eax, eax
pop ebx
add esp, 054h
ret
loc_705d6c:
push eax
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je near ptr loc_705edd
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
push 0
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0Ah
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 7
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[unk_8d521c]
sub edx, dword ptr ds:[unk_8d5218]
mov dword ptr [esp + 04Ch], edx
fild dword ptr [esp + 04Ch]
xor esi, esi
add esp, 030h
test edi, edi
fidiv dword ptr [esp + 010h]
mov dword ptr [esp + 01Ch], esi
fstp dword ptr [esp + 024h]
fild dword ptr ds:[unk_8d5218]
fstp dword ptr [esp + 010h]
jle near ptr loc_705e9a
dec ebx
mov dword ptr [esp + 020h], ebx
fild dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
mov edi, edi
loc_705e10:
fld dword ptr [esp + 010h]
call near ptr __ftol2
fild dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 034h], ecx
fst dword ptr [esp + 030h]
mov ecx, eax
fstp dword ptr [esp + 04Ch]
shl ecx, 8
or ecx, eax
shl ecx, 8
or ecx, eax
shl ecx, 8
or ecx, eax
mov eax, dword ptr [esp + 020h]
push 1
push 0
mov dword ptr [esp + 044h], ecx
mov dword ptr [esp + 060h], ecx
mov dword ptr [esp + 040h], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 050h], eax
mov eax, dword ptr [esp + 020h]
lea ecx, [esp + 034h]
push 2
push ecx
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 060h], edx
mov dword ptr [esp + 064h], eax
call near ptr _im2DRenderLine
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 034h]
add esp, 010h
inc esi
cmp esi, edi
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 01Ch], esi
jl near ptr loc_705e10
loc_705e9a:
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 7
call dword ptr [edx + 020h]
mov eax, dword ptr [esp + 048h]
mov ecx, dword ptr [eax]
push ecx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
add esp, 024h
pop esi
loc_705edd:
pop edi
mov eax, ebp
pop ebp
pop ebx
add esp, 054h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
