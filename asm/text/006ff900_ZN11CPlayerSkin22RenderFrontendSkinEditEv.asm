.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _Z13RpClumpRenderP7RpClump:near
extern _Z13RwFrameRotateP7RwFramePK5RwV3df15RwOpCombineType:near
extern _Z16RwFrameTransformP7RwFramePK11RwMatrixTag15RwOpCombineType:near
extern _Z16RwFrameTranslateP7RwFramePK5RwV3d15RwOpCombineType:near
extern _Z17SetAmbientColoursP10RwRGBAReal:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern angle:byte
extern clump:byte
extern unk_858ca0:byte
extern unk_859e2c:byte
extern unk_c3f04c:byte
public _ZN11CPlayerSkin22RenderFrontendSkinEditEv
public loc_6ff9af
public loc_6ff9b5
.text segment byte public use32 'CODE'
_ZN11CPlayerSkin22RenderFrontendSkinEditEv:
sub esp, 028h
mov eax, dword ptr ds:[Camera]
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr ds:[clump]
push esi
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 03F800000h
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 4], 03FACCCCDh
mov dword ptr [esp + 8], 03DCCCCCDh
mov dword ptr [esp + 0Ch], 040F73333h
mov esi, dword ptr [edx + 4]
mov edx, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
push edi
mov edi, dword ptr ds:[unk_c3f04c]
mov eax, edx
sub eax, edi
add ecx, 010h
cmp eax, 7
mov dword ptr [esp + 020h], 03F266666h
mov dword ptr [esp + 024h], 03F266666h
mov dword ptr [esp + 028h], 03F266666h
mov dword ptr [esp + 02Ch], 03F800000h
jbe short loc_6ff9b5
fld dword ptr ds:[angle]
fadd dword ptr ds:[unk_858ca0]
fst dword ptr ds:[angle]
fcomp dword ptr ds:[unk_859e2c]
fnstsw ax
test ah, 041h
jne short loc_6ff9af
fld dword ptr ds:[angle]
fsub dword ptr ds:[unk_859e2c]
fstp dword ptr ds:[angle]
loc_6ff9af:
mov dword ptr ds:[unk_c3f04c], edx
loc_6ff9b5:
push 0
push ecx
push esi
call near ptr _Z16RwFrameTransformP7RwFramePK11RwMatrixTag15RwOpCombineType
push 1
lea ecx, [esp + 018h]
push ecx
push esi
call near ptr _Z16RwFrameTranslateP7RwFramePK5RwV3d15RwOpCombineType
mov edx, dword ptr ds:[angle]
push 1
push edx
lea eax, [esp + 034h]
push eax
push esi
call near ptr _Z13RwFrameRotateP7RwFramePK5RwV3df15RwOpCombineType
push esi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
lea ecx, [esp + 04Ch]
push ecx
call near ptr _Z17SetAmbientColoursP10RwRGBAReal
mov edx, dword ptr ds:[clump]
push edx
call near ptr _Z13RpClumpRenderP7RpClump
add esp, 034h
pop edi
pop esi
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
