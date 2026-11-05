.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CDirectory8FindItemEjRjS0_:near
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming11RequestFileEiiiii:near
extern _ZN10CStreaming19LoadRequestedModelsEv:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN15CClothesBuilder13BlendGeometryEP7RpClumpPKcS3_S3_fff:near
extern _ZN15CClothesBuilder14StoreBoneArrayEP7RpClumpi:near
extern _ZN15CClothesBuilder15RequestGeometryEij:near
extern _ZN7CKeyGen17AppendStringToKeyEjPKc:near
extern _ZN8CClothes17ms_clothesImageIdE:byte
extern _playerImg:byte
extern aFat:byte
extern aNormal_0:byte
extern aRipped:byte
extern a_dff:byte
extern unk_a9b6c4:byte
public _ZN15CClothesBuilder22ConstructGeometryArrayEPP10RpGeometryPjfff
public loc_5a55c2
public loc_5a563c
public loc_5a5687
public loc_5a5691
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder22ConstructGeometryArrayEPP10RpGeometryPjfff:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
push ebx
push ebp
push esi
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [esp + 020h]
mov ebp, offset unk_a9b6c4
push edi
mov esi, 0180h
lea ebx, [eax + 4]
sub ebp, eax
loc_5a55c2:
mov ecx, dword ptr [ebx - 4]
test ecx, ecx
je near ptr loc_5a5687
mov eax, dword ptr [ebx + ebp*1]
or byte ptr [eax + 013h], 2
push offset a_dff
push ecx
call near ptr _ZN7CKeyGen17AppendStringToKeyEjPKc
add esp, 8
lea ecx, [esp + 014h]
push ecx
lea edx, [esp + 01Ch]
push edx
push eax
mov ecx, offset _playerImg
call near ptr _ZN10CDirectory8FindItemEjRjS0_
mov eax, dword ptr ds:[_ZN8CClothes17ms_clothesImageIdE]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
push 012h
push eax
push ecx
push edx
push esi
call near ptr _ZN10CStreaming11RequestFileEiiiii
push 1
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
lea eax, [esi + 1]
lea ecx, [eax - 0180h]
add esp, 018h
cmp ecx, 0Ah
jge short loc_5a563c
mov ecx, dword ptr [ebx]
test ecx, ecx
je short loc_5a563c
push ecx
push eax
call near ptr _ZN15CClothesBuilder15RequestGeometryEij
add esp, 8
call near ptr _ZN10CStreaming19LoadRequestedModelsEv
loc_5a563c:
mov edx, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 02Ch]
mov edi, dword ptr [ebx + ebp*1]
mov eax, dword ptr [edi + 01Ch]
push edx
mov edx, dword ptr [esp + 02Ch]
push ecx
push edx
push offset aRipped
push offset aFat
push offset aNormal_0
push eax
call near ptr _ZN15CClothesBuilder13BlendGeometryEP7RpClumpPKcS3_S3_fff
mov ecx, dword ptr [esp + 02Ch]
lea edx, [esi - 0180h]
mov dword ptr [ecx], eax
mov eax, dword ptr [edi + 01Ch]
push edx
push eax
call near ptr _ZN15CClothesBuilder14StoreBoneArrayEP7RpClumpi
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 028h
jmp short loc_5a5691
loc_5a5687:
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ecx], 0
loc_5a5691:
mov ecx, dword ptr [esp + 010h]
inc esi
add ecx, 4
lea edx, [esi - 0180h]
add ebx, 4
cmp edx, 0Ah
mov dword ptr [esp + 010h], ecx
jl near ptr loc_5a55c2
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
