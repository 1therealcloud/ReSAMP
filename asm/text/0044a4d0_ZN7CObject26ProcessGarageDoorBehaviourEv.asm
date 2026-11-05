.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CGarages__BuildRotatedDoorMatrix:near
extern CGarages__FindGarageForThisDoor:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern unk_858b1c:byte
extern unk_859030:byte
extern unk_8599a0:byte
extern unk_8599a4:byte
extern unk_96c080:byte
extern unk_96c094:byte
extern unk_96c096:byte
public _ZN7CObject26ProcessGarageDoorBehaviourEv
public loc_44a4ef
public loc_44a50f
public loc_44a512
public loc_44a592
public loc_44a5a2
public loc_44a5bf
public loc_44a5e0
public loc_44a5f3
public loc_44a63d
public loc_44a645
public loc_44a650
.text segment byte public use32 'CODE'
_ZN7CObject26ProcessGarageDoorBehaviourEv:
sub esp, 010h
push esi
mov esi, ecx
mov al, byte ptr [esi + 0147h]
test al, al
jge short loc_44a4ef
push esi
call near ptr CGarages__FindGarageForThisDoor
add esp, 4
mov byte ptr [esi + 0147h], al
loc_44a4ef:
mov dl, byte ptr [esi + 0147h]
test dl, dl
jl near ptr loc_44a650
mov eax, dword ptr [esi + 0170h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_44a50f
lea eax, [ecx + 030h]
jmp short loc_44a512
loc_44a50f:
add eax, 4
loc_44a512:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 8], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], eax
movsx eax, word ptr [esi + 022h]
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 014h]
fsub dword ptr [eax + 8]
movsx eax, dl
imul eax, eax, 0D8h
fsub dword ptr ds:[unk_858b1c]
test byte ptr [eax + unk_96c096], 8
je short loc_44a5a2
fmul dword ptr [eax + unk_96c080]
mov edx, dword ptr [esi + 014h]
fmul dword ptr ds:[unk_8599a4]
fadd dword ptr [esp + 010h]
fstp dword ptr [edx + 038h]
movsx eax, byte ptr [esi + 0147h]
imul eax, eax, 0D8h
mov ecx, dword ptr [eax + unk_96c080]
mov dword ptr [esp + 4], ecx
test byte ptr [eax + unk_96c096], 010h
je short loc_44a592
fld dword ptr [esp + 4]
fchs
fstp dword ptr [esp + 4]
loc_44a592:
mov edx, dword ptr [esp + 4]
push edx
push esi
call near ptr CGarages__BuildRotatedDoorMatrix
add esp, 8
jmp short loc_44a5f3
loc_44a5a2:
mov cl, byte ptr [eax + unk_96c094]
cmp cl, 02Ch
jne short loc_44a5bf
fmul dword ptr [eax + unk_96c080]
mov eax, dword ptr [esi + 014h]
fsubr dword ptr [esp + 010h]
fstp dword ptr [eax + 038h]
jmp short loc_44a5f3
loc_44a5bf:
cmp cl, 02Dh
mov ecx, dword ptr [esi + 014h]
jne short loc_44a5e0
fstp st(0)
fld dword ptr [eax + unk_96c080]
fmul dword ptr [ecx]
fmul dword ptr ds:[unk_859030]
fsubr dword ptr [esp + 8]
fstp dword ptr [ecx + 030h]
jmp short loc_44a5f3
loc_44a5e0:
fmul dword ptr [eax + unk_96c080]
fmul dword ptr ds:[unk_8599a0]
fadd dword ptr [esp + 010h]
fstp dword ptr [ecx + 038h]
loc_44a5f3:
movsx edx, byte ptr [esi + 0147h]
imul edx, edx, 0D8h
xor eax, eax
mov al, byte ptr [edx + unk_96c096]
mov edx, dword ptr [esi + 01Ch]
shr eax, 6
xor eax, edx
and eax, 1
xor edx, eax
mov eax, dword ptr [esi + 018h]
test eax, eax
mov dword ptr [esi + 01Ch], edx
je short loc_44a645
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_44a63d
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
mov ecx, esi
pop esi
add esp, 010h
jmp near ptr _ZN7CEntity13UpdateRwFrameEv
loc_44a63d:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_44a645:
mov ecx, esi
pop esi
add esp, 010h
jmp near ptr _ZN7CEntity13UpdateRwFrameEv
loc_44a650:
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
