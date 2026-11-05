.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic:near
extern unk_8d60bc:byte
public sub_734970
public loc_734995
public loc_7349b4
public loc_7349c1
public loc_7349db
.text segment byte public use32 'CODE'
sub_734970:
mov al, byte ptr ds:[unk_8d60bc]
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esi + 03Ch]
test al, al
mov al, byte ptr [esi + 04Ch]
je short loc_7349b4
test al, 2
je short loc_734995
push esi
call near ptr _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic
add esp, 4
loc_734995:
mov eax, dword ptr [edi + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
push eax
push 1
lea ecx, [esi + 01Ch]
push ecx
lea edx, [esp + 018h]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 014h
jmp short loc_7349db
loc_7349b4:
test al, 2
je short loc_7349c1
push esi
call near ptr _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic
add esp, 4
loc_7349c1:
mov eax, dword ptr [edi + 4]
add eax, 010h
push eax
push 1
lea ecx, [esi + 01Ch]
push ecx
lea edx, [esp + 014h]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 010h
loc_7349db:
mov eax, dword ptr [esp + 01Ch]
fld dword ptr [esp + 8]
fadd dword ptr [eax]
pop edi
fstp dword ptr [eax]
fld dword ptr [esp + 8]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [esp + 0Ch]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
mov eax, esi
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
