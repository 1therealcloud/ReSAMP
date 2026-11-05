.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType:near
extern _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType:near
extern unk_882ed4:byte
extern unk_882ee0:byte
extern unk_882f2c:byte
public sub_7cc760
.text segment byte public use32 'CODE'
sub_7cc760:
sub esp, 04Ch
push esi
mov esi, dword ptr [esp + 058h]
push edi
mov ecx, 010h
lea edi, [esp + 014h]
push 2
rep movsd
fld dword ptr [esp + 028h]
fchs
fld dword ptr [esp + 018h]
fpatan
mov esi, dword ptr [esp + 05Ch]
lea eax, [esp + 018h]
push offset unk_882ed4
push eax
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 03F800000h
fstp dword ptr [esi]
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
fld dword ptr [esi]
fmul dword ptr ds:[unk_882f2c]
add esp, 0Ch
lea edx, [esp + 014h]
push 2
push ecx
lea ecx, [esp + 010h]
fstp dword ptr [esp]
push ecx
push edx
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
push 2
lea eax, [esp + 028h]
push offset unk_882ee0
push eax
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 044h]
add esp, 01Ch
mov dword ptr [esi + 4], ecx
mov ecx, dword ptr [esp + 044h]
mov dword ptr [esi + 0Ch], edx
mov edx, dword ptr [esp + 048h]
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 014h], edx
mov eax, esi
pop edi
pop esi
add esp, 04Ch
ret
db 090h,090h
.text ends
end
